import AppKit
import SwiftUI
import UniformTypeIdentifiers
import VapulaCore

struct HelpView: View {
  @Environment(HelpNavigation.self) private var navigation
  @AppStorage("language") private var language = "es"
  @State private var catalog: HelpCatalog?
  @State private var search = ""
  @State private var loadError: String?
  @State private var sampleError: String?
  @State private var sampleSaved = false
  @FocusState private var searchFocused: Bool

  private var matchingTopics: [HelpTopic] { catalog?.matchingTopics(search) ?? [] }
  private var selectedTopic: HelpTopic? { catalog?.topics.first { $0.id == navigation.topicID } }
  var body: some View {
    NavigationSplitView {
      VStack(spacing: 0) {
        HStack {
          Image(systemName: "magnifyingglass").foregroundStyle(.secondary).accessibilityHidden(true)
          TextField(L("Buscar en la ayuda"), text: $search).textFieldStyle(.plain).focused($searchFocused).onSubmit {
            if let topic = matchingTopics.first { navigation.navigate(to: topic.id, section: topic.firstMatchingSection(search)) }
          }
          if !search.isEmpty { Button { search = "" } label: { Image(systemName: "xmark.circle.fill") }.buttonStyle(.plain).accessibilityLabel(L("Borrar búsqueda")) }
        }.padding(12)
        Divider()
        List(selection: Binding<String?>(get: { navigation.topicID }, set: { if let id = $0 { navigation.navigate(to: id, section: catalog?.topics.first { $0.id == id }?.firstMatchingSection(search)) } })) {
          ForEach(catalog?.groups ?? []) { group in
            let topics = matchingTopics.filter { $0.group == group.id }
            if !topics.isEmpty {
              Section(group.title) {
                ForEach(topics) { topic in Text(topic.title).tag(topic.id).padding(.vertical, 3) }
              }
            }
          }
        }.listStyle(.sidebar)
        if matchingTopics.isEmpty && catalog != nil {
          Text(L("Sin coincidencias. Prueba otro término o borra la búsqueda.")).font(.callout).foregroundStyle(.secondary).padding()
        }
      }.navigationSplitViewColumnWidth(min: 230, ideal: 270, max: 340)
    } detail: {
      if let topic = selectedTopic {
        HelpTopicView(topic: topic, request: navigation.request, sectionID: navigation.sectionID, navigate: { reference in
          search = ""; navigation.navigate(to: reference.topic, section: reference.section)
        }, saveSample: saveSample)
      } else if let loadError {
        ContentUnavailableView(L("No se pudo abrir la ayuda"), systemImage: "exclamationmark.triangle", description: Text(loadError))
      } else { ProgressView() }
    }
    .navigationTitle(L("Ayuda de VAPULA"))
    .toolbar {
      ToolbarItem {
        Button { searchFocused = true } label: { Label(L("Buscar en la ayuda"), systemImage: "magnifyingglass") }
          .keyboardShortcut("f", modifiers: .command)
      }
      ToolbarItem { SettingsLink { Label(L("Idioma"), systemImage: "globe") } }
    }
    .task(id: language) {
      do {
        catalog = try HelpCatalog.load(language: InterfaceLanguage(rawValue: language) ?? .spanish)
        loadError = nil
      } catch { catalog = nil; loadError = D(error.localizedDescription) }
    }
    .alert(L("No se pudo guardar el ejemplo"), isPresented: Binding(get: { sampleError != nil }, set: { if !$0 { sampleError = nil } })) {
      Button(L("Entendido")) { sampleError = nil }
    } message: { Text(sampleError ?? "") }
    .alert(L("Ejemplo guardado"), isPresented: $sampleSaved) {
      Button(L("Entendido")) {}
    } message: { Text(L("Crea un proyecto e importa el CSV desde la carpeta que elegiste.")) }
  }

  private func saveSample() {
    guard let url = HelpCatalog.sampleDataURL else { sampleError = L("No se encontró el archivo de ejemplo en la aplicación."); return }
    let panel = NSSavePanel()
    panel.title = L("Guardar datos de ejemplo")
    panel.nameFieldStringValue = "vapula-help-example.csv"
    panel.allowedContentTypes = [.commaSeparatedText]
    panel.canCreateDirectories = true
    guard panel.runModal() == .OK, let target = panel.url else { return }
    do {
      // Match export policy: an existing document is never replaced by this convenience action.
      try Data(contentsOf: url).write(to: target, options: .withoutOverwriting)
      sampleSaved = true
    } catch { sampleError = D(error.localizedDescription) }
  }
}

private struct HelpTopicView: View {
  let topic: HelpTopic
  let request: Int
  let sectionID: String?
  let navigate: (HelpReference) -> Void
  let saveSample: () -> Void
  var body: some View {
    ScrollViewReader { proxy in
      ScrollView {
        VStack(alignment: .leading, spacing: 26) {
          VStack(alignment: .leading, spacing: 10) {
            Text(topic.title).font(.largeTitle.weight(.semibold)).accessibilityAddTraits(.isHeader)
            Text(topic.summary).font(.title3).foregroundStyle(.secondary)
          }.id("top")
          if topic.offersSample {
            Button(action: saveSample) { Label(L("Guardar datos de ejemplo…"), systemImage: "square.and.arrow.down") }.buttonStyle(.borderedProminent)
          }
          if topic.sections.count > 5 {
            DisclosureGroup(L("En esta página")) {
              VStack(alignment: .leading, spacing: 10) {
                ForEach(topic.sections) { section in
                  Button(section.title) { proxy.scrollTo(section.id, anchor: .top) }.buttonStyle(.link)
                }
              }.padding(.top, 12)
            }
          }
          ForEach(topic.sections) { section in HelpSectionView(section: section).id(section.id) }
          if !topic.related.isEmpty {
            Divider()
            Text(L("Temas relacionados")).font(.headline).accessibilityAddTraits(.isHeader)
            ForEach(topic.related, id: \.self) { reference in
              Button { navigate(reference) } label: { Label(reference.title, systemImage: "arrow.right.circle") }.buttonStyle(.link)
            }
          }
        }.font(.system(size: 15)).textSelection(.enabled).padding(32).frame(maxWidth: 640, alignment: .leading).frame(maxWidth: .infinity, alignment: .leading)
      }
      .onChange(of: request, initial: true) { _, _ in proxy.scrollTo(sectionID ?? "top", anchor: .top) }
      .onChange(of: topic.id) { _, _ in proxy.scrollTo(sectionID ?? "top", anchor: .top) }
    }
  }
}
private struct HelpSectionView: View {
  let section: HelpSection
  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      Text(section.title).font(.title2.weight(.semibold)).accessibilityAddTraits(.isHeader)
      ForEach(section.paragraphs, id: \.self) { Text($0).fixedSize(horizontal: false, vertical: true) }
      ForEach(section.steps, id: \.self) { step in
        let number = section.steps.firstIndex(of: step) ?? 0
        HStack(alignment: .top, spacing: 12) {
          Text("\(number + 1).").monospacedDigit().foregroundStyle(.secondary).frame(minWidth: 22, alignment: .trailing)
          Text(step).fixedSize(horizontal: false, vertical: true)
        }.accessibilityElement(children: .combine)
      }
      ForEach(section.bullets, id: \.self) { item in
        HStack(alignment: .firstTextBaseline, spacing: 12) { Text("•").foregroundStyle(.secondary); Text(item).fixedSize(horizontal: false, vertical: true) }
          .accessibilityElement(children: .combine)
      }
      if let code = section.code {
        Text(code).font(.system(.body, design: .monospaced)).padding(14).frame(maxWidth: .infinity, alignment: .leading)
          .background(.quaternary.opacity(0.3), in: RoundedRectangle(cornerRadius: 8))
      }
    }.lineSpacing(3)
  }
}
