import Foundation

/// Session-only graph history. Physical datasets and result history stay in the project.
public struct WorkflowHistory: Sendable {
  private var previous: [DataWorkflow] = []
  private var next: [DataWorkflow] = []
  public init() {}
  public var canUndo: Bool { !previous.isEmpty }
  public var canRedo: Bool { !next.isEmpty }

  public mutating func record(_ workflow: DataWorkflow) {
    previous.append(workflow)
    if previous.count > 60 { previous.removeFirst() }
    next.removeAll()
  }
  public mutating func undo(_ current: DataWorkflow) -> DataWorkflow? {
    guard let workflow = previous.popLast() else { return nil }
    next.append(current)
    return workflow
  }
  public mutating func redo(_ current: DataWorkflow) -> DataWorkflow? {
    guard let workflow = next.popLast() else { return nil }
    previous.append(current)
    return workflow
  }
}
