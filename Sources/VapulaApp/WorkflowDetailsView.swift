import SwiftUI
import VapulaCore

struct WorkflowDetailsView: View {
  let workspace: Workspace
  let node: WorkflowNode
  @Environment(\.dismiss) private var dismiss
  @FocusState private var nameFocused: Bool
  @State private var name: String
  @State private var notes: String
  private let automaticName: String

  init(workspace: Workspace, node: WorkflowNode) {
    self.workspace = workspace
    self.node = node
    _name = State(initialValue: node.customName ?? "")
    _notes = State(initialValue: node.notes ?? "")
    var automatic = node
    automatic.customName = nil
    automaticName = automatic.displayName
  }
  private var valid: Bool {
    name.count <= WorkflowNode.maximumNameLength && notes.count <= WorkflowNode.maximumNotesLength
  }
  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      Label(L("Nombre y notas"), systemImage: "square.and.pencil").font(.title2.weight(.semibold))
      Text(L("Identifica el propósito de esta caja dentro del flujo.")).font(.callout).foregroundStyle(.secondary)
      VStack(alignment: .leading, spacing: 7) {
        Text(L("Nombre personalizado")).font(.headline)
        TextField(automaticName, text: $name).textFieldStyle(.roundedBorder)
          .accessibilityLabel(L("Nombre personalizado")).focused($nameFocused)
        Text(L("Deja el nombre vacío para usar el nombre automático del paso.")).font(.caption).foregroundStyle(.secondary)
      }
      VStack(alignment: .leading, spacing: 7) {
        HStack {
          Text(L("Notas")).font(.headline)
          Spacer()
          Text(L("\(notes.count) de 2000 caracteres")).font(.caption).monospacedDigit().foregroundStyle(.secondary)
        }
        TextEditor(text: $notes).font(.body).frame(height: 140)
          .padding(6).background(.background, in: RoundedRectangle(cornerRadius: 6))
          .overlay(RoundedRectangle(cornerRadius: 6).strokeBorder(.quaternary))
          .accessibilityLabel(L("Notas de la caja"))
      }
      if !valid {
        Text(L("Usa hasta 180 caracteres para el nombre y 2000 para las notas."))
          .font(.caption).foregroundStyle(.red)
      }
      HStack {
        Button(L("Cancelar")) { dismiss() }.keyboardShortcut(.cancelAction)
        Spacer()
        Button(L("Guardar detalles")) {
          if workspace.saveWorkflowDetails(node.id, name: name, notes: notes) { dismiss() }
        }.buttonStyle(.borderedProminent).keyboardShortcut(.defaultAction).disabled(!valid || workspace.busy)
      }
    }.padding(24).frame(width: 480)
      .task { nameFocused = true }
  }
}
