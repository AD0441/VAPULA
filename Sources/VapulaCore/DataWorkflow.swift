import Foundation

public enum WorkflowKind: String, Codable, Sendable, CaseIterable {
  case data, prepare, missing, quality, analyze, chart, report
  public var title: String {
    switch self {
    case .data: "Datos"; case .prepare: "Preparar"; case .missing: "Tratar ausentes"
    case .quality: "Calidad"; case .analyze: "Analizar"; case .chart: "Gráfico"; case .report: "Informe"
    }
  }
  public var symbol: String {
    switch self {
    case .data: "tablecells"; case .prepare: "slider.horizontal.3"; case .missing: "bandage"
    case .quality: "checkmark.shield"; case .analyze: "function"; case .chart: "chart.bar.xaxis"; case .report: "doc.richtext"
    }
  }
  public var suppliesData: Bool { self == .data || self == .prepare || self == .missing }
  public var compatibleNext: [WorkflowKind] {
    suppliesData ? [.prepare, .missing, .quality, .analyze, .chart] : (self == .report ? [] : [.report])
  }
}
public struct WorkflowPoint: Codable, Equatable, Sendable {
  public var x: Double; public var y: Double
  public init(_ x: Double, _ y: Double) { self.x = x; self.y = y }
}
public struct WorkflowChart: Codable, Equatable, Sendable {
  public var x: String; public var y: String
  public var style: ChartConfiguration
  public init(x: String, y: String = "", style: ChartConfiguration = ChartConfiguration()) {
    self.x = x; self.y = y; self.style = style
  }
  public func normalized() -> Self {
    var request = self
    request.style = style.normalized()
    if ![ChartKind.scatter, .line, .area].contains(request.style.kind) { request.y = "" }
    return request
  }
}
public enum WorkflowTask: Codable, Equatable, Sendable {
  case data(UUID)
  case prepare(Transformation?)
  case quality([QualityRule]?)
  case analyze(AnalysisSpecification?)
  case chart(WorkflowChart?)
  case report
  public var kind: WorkflowKind {
    switch self {
    case .data: .data
    case .prepare(let operation): if case .missing = operation { .missing } else { .prepare }
    case .quality: .quality; case .analyze: .analyze; case .chart: .chart; case .report: .report
    }
  }
  public var configured: Bool {
    switch self {
    case .prepare(let operation): operation != nil
    case .quality(let rules): rules != nil
    case .analyze(let specification): specification != nil
    case .chart(let chart): chart != nil
    default: true
    }
  }
}
public struct WorkflowNode: Codable, Equatable, Identifiable, Sendable {
  public var id = UUID()
  public static let maximumNameLength = 180
  public static let maximumNotesLength = 2_000
  public var name: String
  public var customName: String?
  public var notes: String?
  public var task: WorkflowTask
  public var inputs: [UUID]
  public var position: WorkflowPoint
  public var dirty = true
  public var outputDatasetID: UUID?
  public var outputResultID: UUID?
  public var qualityFindings: [QualityFinding]?
  public var lastError: String?
  public var castApproval: CastApproval?
  public var kind: WorkflowKind { task.kind }
  public init(name: String, task: WorkflowTask, inputs: [UUID] = [], position: WorkflowPoint) {
    self.name = name; self.task = task; self.inputs = inputs; self.position = position
    if case .data(let datasetID) = task { outputDatasetID = datasetID; dirty = false }
  }
}
public struct DataWorkflow: Codable, Equatable, Sendable {
  public var version = 1
  public var nodes: [WorkflowNode] = []
  public init() {}
  public func validate(datasetIDs: Set<UUID>, resultIDs: Set<UUID>) throws {
    guard version == 1, nodes.count <= 500, Set(nodes.map(\.id)).count == nodes.count else {
      throw VapulaError.invalid("El flujo tiene una versión no admitida, demasiados pasos o identificadores duplicados.")
    }
    let byID = Dictionary(uniqueKeysWithValues: nodes.map { ($0.id, $0) })
    for node in nodes {
      guard node.position.x.isFinite, node.position.y.isFinite,
        abs(node.position.x) <= 100_000, abs(node.position.y) <= 100_000,
        node.name.count <= WorkflowNode.maximumNameLength,
        (node.customName?.count ?? 0) <= WorkflowNode.maximumNameLength,
        (node.notes?.count ?? 0) <= WorkflowNode.maximumNotesLength,
        Set(node.inputs).count == node.inputs.count else { throw VapulaError.invalid("Metadatos de nodo no válidos.") }
      if case .data(let id) = node.task {
        guard datasetIDs.contains(id), node.outputDatasetID == id, node.inputs.isEmpty else { throw VapulaError.invalid("La fuente del nodo no pertenece al proyecto.") }
      } else if node.kind != .report, node.inputs.count > 1 { throw VapulaError.invalid("Este paso admite una sola entrada de datos.") }
      if let id = node.outputDatasetID, !datasetIDs.contains(id) { throw VapulaError.invalid("La salida de datos del nodo no existe.") }
      if let id = node.outputResultID, !resultIDs.contains(id) { throw VapulaError.invalid("El resultado del nodo no existe.") }
      for input in node.inputs {
        guard let parent = byID[input], parent.kind.compatibleNext.contains(node.kind) else {
          throw VapulaError.invalid("Conecta datos a operaciones y salidas de análisis, calidad o gráficos a un informe.")
        }
      }
    }
    _ = try executionOrder()
  }
  /// Presentation metadata leaves the task, saved outputs and execution state intact.
  @discardableResult
  public mutating func updateDetails(of id: UUID, name: String, notes: String) throws -> Bool {
    guard let index = nodes.firstIndex(where: { $0.id == id }) else {
      throw VapulaError.invalid("No se encuentra la caja del flujo.")
    }
    let name = name.trimmingCharacters(in: .whitespacesAndNewlines)
    let notes = notes.trimmingCharacters(in: .whitespacesAndNewlines)
    guard name.count <= WorkflowNode.maximumNameLength, notes.count <= WorkflowNode.maximumNotesLength else {
      throw VapulaError.invalid("Usa hasta 180 caracteres para el nombre y 2000 para las notas.")
    }
    let customName = name.isEmpty ? nil : name
    let savedNotes = notes.isEmpty ? nil : notes
    guard nodes[index].customName != customName || nodes[index].notes != savedNotes else { return false }
    nodes[index].customName = customName
    nodes[index].notes = savedNotes
    return true
  }
  /// Copies applied configuration and incoming connections, with fresh output identities.
  @discardableResult
  public mutating func duplicate(_ id: UUID, name: String) throws -> UUID {
    guard nodes.count < 500 else { throw VapulaError.invalid("Este flujo admite hasta 500 cajas.") }
    guard let original = nodes.first(where: { $0.id == id }) else {
      throw VapulaError.invalid("No se encuentra la caja del flujo.")
    }
    let position = try positionForCopy(near: original)
    var copy = WorkflowNode(name: original.name, task: original.task, inputs: original.inputs, position: position)
    // A source copy refers to the same immutable version. Other steps start pending.
    copy.notes = original.notes
    nodes.append(copy)
    do {
      try updateDetails(of: copy.id, name: name, notes: original.notes ?? "")
    } catch {
      nodes.removeLast()
      throw error
    }
    return copy.id
  }
  private func positionForCopy(near original: WorkflowNode) throws -> WorkflowPoint {
    for distance in 1...(nodes.count + 1) {
      for direction in [1.0, -1.0] {
        let position = WorkflowPoint(original.position.x, original.position.y + Double(distance) * 180 * direction)
        guard abs(position.y) <= 100_000 else { continue }
        if !nodes.contains(where: { abs($0.position.x - position.x) < 220 && abs($0.position.y - position.y) < 160 }) {
          return position
        }
      }
    }
    throw VapulaError.invalid("No hay espacio junto a esta caja. Muévela antes de duplicar.")
  }
  public func executionOrder(through target: UUID? = nil) throws -> [UUID] {
    let byID = Dictionary(nodes.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
    var visiting = Set<UUID>(); var visited = Set<UUID>(); var ordered: [UUID] = []
    func visit(_ id: UUID) throws {
      guard let node = byID[id] else { throw VapulaError.invalid("No se encuentra una entrada del flujo.") }
      if visited.contains(id) { return }
      guard visiting.insert(id).inserted else { throw VapulaError.invalid("La conexión crearía un ciclo.") }
      for input in node.inputs { try visit(input) }
      visiting.remove(id); visited.insert(id); ordered.append(id)
    }
    if let target { try visit(target) } else { for node in nodes { try visit(node.id) } }
    return ordered
  }
  public func descendants(of id: UUID) -> Set<UUID> {
    var found: Set<UUID> = [id]; var count = 0
    while count != found.count {
      count = found.count
      for node in nodes where node.inputs.contains(where: { found.contains($0) }) { found.insert(node.id) }
    }
    return found
  }
  /// The menu and canvas offer the same legal upstream families and never a cycle.
  public func connectionCandidates(to id: UUID) -> [WorkflowNode] {
    guard let target = nodes.first(where: { $0.id == id }), target.kind != .data else { return [] }
    let excluded = descendants(of: id)
    return nodes.filter { !excluded.contains($0.id) && $0.kind.compatibleNext.contains(target.kind) }
  }
  public mutating func invalidate(_ id: UUID) {
    let affected = descendants(of: id)
    for index in nodes.indices where affected.contains(nodes[index].id) {
      nodes[index].dirty = true; nodes[index].lastError = nil
    }
  }
  public func insertionPosition(after source: WorkflowNode?) -> WorkflowPoint {
    let x = source.map { $0.position.x + 235 } ?? 112
    var y = source?.position.y ?? 180
    let column = nodes.filter { abs($0.position.x - x) < 220 }
    if column.contains(where: { abs($0.position.y - y) < 180 }) { y = (column.map(\.position.y).max() ?? y) + 185 }
    return WorkflowPoint(x, y)
  }
  public static func inferred(from project: VapulaProject) -> Self {
    var flow = Self(); var byDataset: [UUID: UUID] = [:]
    for version in project.datasets {
      let parent = version.parentID.flatMap { byDataset[$0] }.flatMap { id in flow.nodes.first { $0.id == id } }
      var node = WorkflowNode(name: version.operation?.displayTitle ?? version.name,
        task: parent == nil ? .data(version.id) : .prepare(version.operation),
        inputs: parent.map { [$0.id] } ?? [], position: flow.insertionPosition(after: parent))
      node.outputDatasetID = version.id; node.dirty = false
      byDataset[version.id] = node.id; flow.nodes.append(node)
    }
    for result in project.results {
      guard let input = byDataset[result.datasetID].flatMap({ id in flow.nodes.first { $0.id == id } }) else { continue }
      var node = WorkflowNode(name: result.specification.method.title, task: .analyze(result.specification), inputs: [input.id], position: flow.insertionPosition(after: input))
      node.outputResultID = result.id; node.dirty = false; flow.nodes.append(node)
    }
    return flow
  }
}
extension Transformation {
  public var displayTitle: String {
    switch self {
    case .filter: "Filtrar datos"; case .select: "Seleccionar columnas"; case .rename: "Renombrar columna"
    case .cast: "Convertir tipo"; case .derive: "Columna derivada"; case .sort: "Ordenar datos"
    case .aggregate: "Agrupar y agregar"; case .missing: "Tratar ausentes"; case .addColumn: "Añadir columna"
    case .appendRow: "Añadir fila"; case .editCell: "Corregir celda"; case .removeRows: "Retirar filas"
    }
  }
}
