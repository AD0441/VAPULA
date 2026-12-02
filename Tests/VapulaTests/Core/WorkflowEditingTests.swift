import Foundation
import Testing
import VapulaCore

struct WorkflowEditingTests {
  @Test func namesAndNotesKeepAppliedResultsAndDecodeOlderProjects() throws {
    let resultID = UUID()
    var node = WorkflowNode(name: "Descriptiva", task: .analyze(AnalysisSpecification(method: .descriptive, x: "x")), position: WorkflowPoint(0, 0))
    node.outputResultID = resultID
    node.dirty = false
    var flow = DataWorkflow()
    flow.nodes = [node]
    let original = flow
    let changed = try flow.updateDetails(of: node.id, name: "  Gráfico  ", notes: "  Revisión de café ☕  ")
    #expect(changed)
    #expect(flow.nodes[0].customName == "Gráfico")
    #expect(flow.nodes[0].notes == "Revisión de café ☕")
    #expect(flow.nodes[0].name == original.nodes[0].name)
    #expect(flow.nodes[0].task == original.nodes[0].task)
    #expect(flow.nodes[0].outputResultID == resultID && flow.nodes[0].dirty == false)
    #expect(try JSONDecoder().decode(DataWorkflow.self, from: JSONEncoder().encode(flow)) == flow)

    var legacy = try #require(JSONSerialization.jsonObject(with: JSONEncoder().encode(node)) as? [String: Any])
    legacy.removeValue(forKey: "customName")
    legacy.removeValue(forKey: "notes")
    let decoded = try JSONDecoder().decode(WorkflowNode.self, from: JSONSerialization.data(withJSONObject: legacy))
    #expect(decoded == node)
    let reset = try flow.updateDetails(of: node.id, name: "\n ", notes: " ")
    #expect(reset)
    #expect(flow == original)
    let unchanged = try flow.updateDetails(of: node.id, name: "", notes: "")
    #expect(unchanged == false)
  }

  @Test func invalidDetailsLeaveTheGraphUntouched() throws {
    let datasetID = UUID()
    let node = WorkflowNode(name: "Datos", task: .data(datasetID), position: WorkflowPoint(0, 0))
    var flow = DataWorkflow()
    flow.nodes = [node]
    let original = flow
    #expect(throws: VapulaError.self) {
      try flow.updateDetails(of: node.id, name: String(repeating: "é", count: 181), notes: "")
    }
    #expect(throws: VapulaError.self) {
      try flow.updateDetails(of: node.id, name: "válido", notes: String(repeating: "x", count: 2_001))
    }
    #expect(flow == original)
    flow.nodes[0].notes = String(repeating: "x", count: 2_001)
    #expect(throws: VapulaError.self) {
      try flow.validate(datasetIDs: [datasetID], resultIDs: [])
    }
  }

  @Test func copiesKeepInputsButNeverReuseExecutionOutputsOrApprovals() throws {
    let datasetID = UUID()
    let source = WorkflowNode(name: "CSV", task: .data(datasetID), position: WorkflowPoint(100, 100))
    var analysis = WorkflowNode(name: "Descriptiva", task: .analyze(AnalysisSpecification(method: .descriptive, x: "x")), inputs: [source.id], position: WorkflowPoint(335, 100))
    analysis.outputResultID = UUID()
    analysis.outputDatasetID = datasetID
    analysis.dirty = false
    analysis.lastError = "Error anterior"
    analysis.notes = "Usar esta columna"
    var flow = DataWorkflow()
    flow.nodes = [source, analysis]
    let copyID = try flow.duplicate(analysis.id, name: "Alternativa")
    let copy = try #require(flow.nodes.first { $0.id == copyID })
    #expect(copy.id != analysis.id && copy.inputs == analysis.inputs && copy.task == analysis.task)
    #expect(copy.customName == "Alternativa" && copy.notes == analysis.notes)
    #expect(copy.outputResultID == nil && copy.outputDatasetID == nil && copy.lastError == nil)
    #expect(copy.qualityFindings == nil && copy.castApproval == nil && copy.dirty)
    #expect(flow.nodes[1] == analysis)
    #expect(copy.position != analysis.position)
    let aliasID = try flow.duplicate(source.id, name: "La misma fuente")
    let alias = try #require(flow.nodes.first { $0.id == aliasID })
    #expect(alias.outputDatasetID == datasetID && alias.inputs.isEmpty && alias.dirty == false)
    try flow.validate(datasetIDs: [datasetID], resultIDs: [try #require(analysis.outputResultID)])
  }

  @Test func duplicatedCastsRequireASeparateLossReview() throws {
    let datasetID = UUID()
    let source = WorkflowNode(name: "Entrada", task: .data(datasetID), position: WorkflowPoint(0, 0))
    var cast = WorkflowNode(name: "Convertir", task: .prepare(.cast(column: "text", type: .number)), inputs: [source.id], position: WorkflowPoint(235, 0))
    cast.castApproval = CastApproval(datasetID: datasetID, column: "text", type: .number, newNulls: 2)
    var flow = DataWorkflow()
    flow.nodes = [source, cast]
    let copyID = try flow.duplicate(cast.id, name: "Otra conversión")
    let copy = try #require(flow.nodes.first { $0.id == copyID })
    #expect(copy.task == cast.task && copy.castApproval == nil)
    #expect(flow.nodes[1].castApproval == cast.castApproval)
  }

  @Test(arguments: [-100_000.0, 100_000.0])
  func copiesStayWithinTheCanvasNearItsEdges(_ y: Double) throws {
    let source = WorkflowNode(name: "Fuente", task: .data(UUID()), position: WorkflowPoint(90_000, y))
    var flow = DataWorkflow()
    flow.nodes = [source]
    let firstID = try flow.duplicate(source.id, name: "Primera copia")
    let secondID = try flow.duplicate(source.id, name: "Segunda copia")
    let first = try #require(flow.nodes.first { $0.id == firstID })
    let second = try #require(flow.nodes.first { $0.id == secondID })
    #expect(abs(first.position.y) <= 100_000 && abs(second.position.y) <= 100_000)
    #expect(first.position != second.position)
    #expect(abs(first.position.y - y) == 180)
    #expect(abs(second.position.y - y) == 360)
  }

  @Test func copyingRejectsAnInvalidNameAndTheNodeLimitWithoutPartialInsertion() throws {
    let source = WorkflowNode(name: "Fuente", task: .data(UUID()), position: WorkflowPoint(0, 0))
    var flow = DataWorkflow()
    flow.nodes = [source]
    #expect(throws: VapulaError.self) { try flow.duplicate(source.id, name: String(repeating: "x", count: 181)) }
    #expect(flow.nodes == [source])
    flow.nodes += (1..<500).map { index in
      WorkflowNode(name: "Fuente \(index)", task: source.task, position: WorkflowPoint(0, Double(index) * 180))
    }
    let full = flow
    #expect(throws: VapulaError.self) { try flow.duplicate(source.id, name: "Copia") }
    #expect(flow == full)
  }

  @Test func undoRedoPreserveGraphStatesAndNewEditsDiscardTheOldFuture() throws {
    let source = WorkflowNode(name: "Fuente", task: .data(UUID()), position: WorkflowPoint(0, 0))
    var flow = DataWorkflow()
    flow.nodes = [source]
    let original = flow
    var history = WorkflowHistory()
    history.record(flow)
    try flow.updateDetails(of: source.id, name: "Entrada", notes: "Mantener")
    let renamed = flow
    history.record(flow)
    let copyID = try flow.duplicate(source.id, name: "Copia")
    let duplicated = flow
    let beforeDuplication = history.undo(flow)
    flow = try #require(beforeDuplication)
    #expect(flow == renamed && history.canRedo)
    let beforeNaming = history.undo(flow)
    flow = try #require(beforeNaming)
    #expect(flow == original && history.canUndo == false)
    let namedAgain = history.redo(flow)
    flow = try #require(namedAgain)
    #expect(flow == renamed)
    let duplicatedAgain = history.redo(flow)
    flow = try #require(duplicatedAgain)
    #expect(flow == duplicated && flow.nodes.last?.id == copyID && history.canRedo == false)
    let beforeNewEdit = history.undo(flow)
    flow = try #require(beforeNewEdit)
    history.record(flow)
    try flow.updateDetails(of: source.id, name: "Otra decisión", notes: "")
    let unavailable = history.redo(flow)
    #expect(history.canRedo == false && unavailable == nil)
  }

  @Test func historyIsBoundedAndCanStartFreshForAnotherProject() throws {
    var flow = DataWorkflow()
    var history = WorkflowHistory()
    for index in 0..<65 {
      flow.version = index
      history.record(flow)
    }
    for expected in (5..<65).reversed() {
      let previous = history.undo(flow)
      flow = try #require(previous)
      #expect(flow.version == expected)
    }
    #expect(history.canUndo == false && history.canRedo)
    history = WorkflowHistory()
    #expect(history.canUndo == false && history.canRedo == false)
  }
}
