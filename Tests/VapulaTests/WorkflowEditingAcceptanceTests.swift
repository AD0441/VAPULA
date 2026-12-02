import Foundation
import Testing
import VapulaCore
import VapulaData

struct WorkflowEditingAcceptanceTests {
  @Test func duplicateExecutesIndependentlyAndPersistsNamesNotesAndSortDirection() async throws {
    let directory = FileManager.default.temporaryDirectory.appendingPathComponent("vapula-editing-\(UUID())")
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: directory) }
    let package = directory.appendingPathComponent("flujo.vapula")
    let engine = DataEngine()
    _ = try await engine.create(at: package, name: "Organizar el flujo")
    let csv = directory.appendingPathComponent("input.csv")
    let sourceBytes = Data("id,x\n1,2\n2,8\n3,4\n4,\n".utf8)
    try sourceBytes.write(to: csv)
    let version = try await engine.importFile(csv, options: ImportOptions())
    var chartStyle = ChartConfiguration()
    chartStyle.binCount = 2
    let histogram = WorkflowChart(x: "x", y: "id", style: chartStyle)
    let chartOutput = try await engine.workflowChart(datasetID: version.id, request: histogram)
    #expect(chartOutput.request == histogram.normalized())
    #expect(chartOutput.request.y.isEmpty && chartOutput.request.style.binCount == 5)
    chartStyle.kind = .scatter
    let scatter = WorkflowChart(x: "x", y: "id", style: chartStyle)
    let scatterOutput = try await engine.workflowChart(datasetID: version.id, request: scatter)
    #expect(scatterOutput.request == scatter.normalized() && scatterOutput.request.y == "id")
    let source = WorkflowNode(name: "Fuente", task: .data(version.id), position: WorkflowPoint(100, 100))
    let sort = WorkflowNode(name: "Ordenar", task: .prepare(.sort(column: "x", ascending: false)), inputs: [source.id], position: WorkflowPoint(335, 100))
    let analysis = WorkflowNode(name: "Descriptiva", task: .analyze(AnalysisSpecification(method: .descriptive, x: "x")), inputs: [sort.id], position: WorkflowPoint(570, 100))
    var flow = DataWorkflow()
    flow.nodes = [source, sort, analysis]
    try flow.updateDetails(of: analysis.id, name: "Café · análisis inicial", notes: "Valores observados; conservar origen.")
    let first = try await engine.executeWorkflow(flow)
    flow = try #require(first.project.workflow)
    let originalResultID = try #require(flow.nodes.first { $0.id == analysis.id }?.outputResultID)
    let copyID = try flow.duplicate(analysis.id, name: "Comparación")
    let second = try await engine.executeWorkflow(flow, through: copyID)
    flow = try #require(second.project.workflow)
    let copyResultID = try #require(flow.nodes.first { $0.id == copyID }?.outputResultID)
    #expect(copyResultID != originalResultID)
    #expect(second.project.results.count == 2 && second.project.datasets.count == 2)
    #expect(second.project.results[0].metrics == second.project.results[1].metrics)
    #expect(flow.nodes.first { $0.id == analysis.id }?.outputResultID == originalResultID)
    let sortedID = try #require(flow.nodes.first { $0.id == sort.id }?.outputDatasetID)
    let rows = try await engine.page(datasetID: sortedID).rows
    #expect(rows.map { $0.cells[1] } == ["8", "4", "2", nil])
    try flow.updateDetails(of: sort.id, name: "Mayor a menor", notes: "Ausentes al final")
    try await engine.saveWorkflow(flow)
    await engine.close()
    let reopened = try await engine.open(at: package)
    #expect(reopened.workflow == flow)
    #expect(reopened.results.count == 2 && reopened.datasets.count == 2)
    #expect(try Data(contentsOf: csv) == sourceBytes)
    await engine.close()
  }
}
