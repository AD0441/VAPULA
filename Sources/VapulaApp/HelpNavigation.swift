import SwiftUI
import VapulaCore

@Observable
final class HelpNavigation {
  var topicID = "first-result"
  var sectionID: String?
  var request = 0
  func navigate(to topic: String, section: String? = nil) {
    topicID = topic; sectionID = section; request += 1
  }
  static func topic(for kind: WorkflowKind) -> String {
    switch kind {
    case .data: "import"
    case .prepare: "prepare"
    case .missing: "missing"
    case .quality: "quality"
    case .analyze: "analyze"
    case .chart: "charts"
    case .report: "reports"
    }
  }
}

struct HelpButton: View {
  let topic: String
  @Environment(HelpNavigation.self) private var navigation
  @Environment(\.openWindow) private var openWindow
  var body: some View {
    Button {
      navigation.navigate(to: topic)
      openWindow(id: "help")
    } label: { Image(systemName: "questionmark.circle") }
      .help(L("Abrir ayuda de esta sección"))
      .accessibilityLabel(L("Abrir ayuda de esta sección"))
  }
}

struct VapulaHelpCommands: Commands {
  let navigation: HelpNavigation
  @Environment(\.openWindow) private var openWindow
  var body: some Commands {
    CommandGroup(replacing: .help) {
      Button(L("Ayuda de VAPULA")) { show("first-result") }.keyboardShortcut("?", modifiers: .command)
      Button(L("Glosario")) { show("glossary") }
      Button(L("Problemas frecuentes")) { show("troubleshooting") }
    }
  }
  private func show(_ topic: String) {
    navigation.navigate(to: topic)
    openWindow(id: "help")
  }
}
