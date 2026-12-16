import Foundation

/// Bundled task guides. Control names are resolved through the same catalog as the interface.
public struct HelpCatalog: Codable, Sendable {
  public let language: String
  public let title: String
  public let groups: [HelpGroup]
  public let topics: [HelpTopic]
  public let referencedLabels: [String]

  public static func load(language: InterfaceLanguage) throws -> Self {
    guard let url = Bundle.module.url(forResource: "Help-\(language.rawValue)", withExtension: "json") else {
      throw CocoaError(.fileNoSuchFile)
    }
    let raw = try String(contentsOf: url, encoding: .utf8)
    // Replace in decoded strings, so quotes and backslashes in translated labels remain literal.
    let catalog = try JSONDecoder().decode(Self.self, from: Data(raw.utf8))
    func resolve(_ text: String) -> String {
      catalog.referencedLabels.reduce(text) { value, key in
        value.replacingOccurrences(of: "{{\(key)}}", with: InterfaceText.label(key, in: language))
      }
    }
    return Self(language: catalog.language, title: resolve(catalog.title),
      groups: catalog.groups.map { HelpGroup(id: $0.id, title: resolve($0.title)) },
      topics: catalog.topics.map { topic in
        HelpTopic(id: topic.id, group: topic.group, title: resolve(topic.title), summary: resolve(topic.summary),
          sections: topic.sections.map { section in
            HelpSection(id: section.id, title: resolve(section.title), paragraphs: section.paragraphs.map(resolve),
              steps: section.steps.map(resolve), bullets: section.bullets.map(resolve), code: section.code)
          }, related: topic.related.map { HelpReference(topic: $0.topic, section: $0.section, title: resolve($0.title)) },
          offersSample: topic.offersSample)
      }, referencedLabels: catalog.referencedLabels)
  }

  public static var sampleDataURL: URL? {
    Bundle.module.url(forResource: "vapula-help-example", withExtension: "csv")
  }

  public func matchingTopics(_ query: String) -> [HelpTopic] {
    let words = query.foldedForHelp.split(whereSeparator: \.isWhitespace)
    guard !words.isEmpty else { return topics }
    return topics.filter { topic in
      let haystack = topic.searchText.foldedForHelp
      return words.allSatisfy { haystack.contains($0) }
    }
  }

  public func contains(_ reference: HelpReference) -> Bool {
    guard let topic = topics.first(where: { $0.id == reference.topic }) else { return false }
    return reference.section.map { id in topic.sections.contains { $0.id == id } } ?? true
  }
}

public struct HelpGroup: Codable, Identifiable, Sendable {
  public let id: String
  public let title: String
}
public struct HelpTopic: Codable, Identifiable, Sendable {
  public let id: String
  public let group: String
  public let title: String
  public let summary: String
  public let sections: [HelpSection]
  public let related: [HelpReference]
  public let offersSample: Bool
  public func firstMatchingSection(_ query: String) -> String? {
    let words = query.foldedForHelp.split(whereSeparator: \.isWhitespace)
    guard !words.isEmpty else { return nil }
    return sections.first { section in
      let text = ([section.title] + section.paragraphs + section.steps + section.bullets).joined(separator: "\n").foldedForHelp
      return words.allSatisfy { text.contains($0) }
    }?.id
  }
  public var searchText: String {
    ([title, summary] + sections.flatMap { [$0.title] + $0.paragraphs + $0.steps + $0.bullets }).joined(separator: "\n")
  }
}
public struct HelpSection: Codable, Identifiable, Sendable {
  public let id: String
  public let title: String
  public let paragraphs: [String]
  public let steps: [String]
  public let bullets: [String]
  public let code: String?
}
public struct HelpReference: Codable, Hashable, Sendable {
  public let topic: String
  public let section: String?
  public let title: String
}
private extension String {
  var foldedForHelp: String { folding(options: [.caseInsensitive, .diacriticInsensitive], locale: Locale(identifier: "en_US_POSIX")) }
}
