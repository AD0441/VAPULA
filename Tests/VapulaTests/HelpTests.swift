import Foundation
import PDFKit
import Testing
@testable import VapulaCore
import VapulaData
import VapulaReports

struct HelpTests {
  @Test func bothLanguagesHaveEquivalentStructureAndResolvedLinksAndLabels() throws {
    let spanish = try HelpCatalog.load(language: .spanish)
    let english = try HelpCatalog.load(language: .english)
    #expect(spanish.language == "es" && english.language == "en")
    #expect(spanish.groups.map(\.id) == english.groups.map(\.id))
    #expect(spanish.topics.map(\.id) == english.topics.map(\.id))
    #expect(spanish.referencedLabels == english.referencedLabels)
    #expect(spanish.referencedLabels.allSatisfy { InterfaceText.english[$0] != nil })
    for (es, en) in zip(spanish.topics, english.topics) {
      #expect(es.group == en.group && es.offersSample == en.offersSample)
      #expect(es.sections.map(\.id) == en.sections.map(\.id))
      #expect(es.related.map(\.topic) == en.related.map(\.topic))
      #expect(es.related.map(\.section) == en.related.map(\.section))
      for (left, right) in zip(es.sections, en.sections) {
        #expect(left.paragraphs.count == right.paragraphs.count)
        #expect(left.steps.count == right.steps.count)
        #expect(left.bullets.count == right.bullets.count)
        #expect(left.code == right.code)
      }
    }
    for book in [spanish, english] {
      #expect(Set(book.topics.map(\.id)).count == book.topics.count)
      for topic in book.topics {
        #expect(book.groups.contains { $0.id == topic.group })
        #expect(topic.title.isEmpty == false && topic.summary.isEmpty == false)
        #expect(topic.searchText.contains("{{") == false)
        #expect(topic.searchText.contains("%@") == false)
        #expect(Set(topic.sections.map(\.id)).count == topic.sections.count)
        #expect(topic.related.allSatisfy { book.contains($0) })
        for section in topic.sections { #expect(Set(section.steps).count == section.steps.count) }
      }
      // Context buttons and menu commands route to real guides in both languages.
      let routes = ["first-result", "workflow", "import", "prepare", "missing", "quality", "analyze", "charts", "reports", "glossary", "troubleshooting"]
      #expect(routes.allSatisfy { id in book.topics.contains { $0.id == id } })
    }
  }

  @Test func searchFindsUnaccentedTermsAndEnglishEquivalents() throws {
    let es = try HelpCatalog.load(language: .spanish)
    let en = try HelpCatalog.load(language: .english)
    #expect(es.matchingTopics("REGRESION").contains { $0.id == "glossary" })
    #expect(es.matchingTopics("standard deviation").contains { $0.id == "glossary" })
    #expect(en.matchingTopics("export report").contains { $0.id == "reports" })
    let glossary = try #require(en.topics.first { $0.id == "glossary" })
    #expect(glossary.firstMatchingSection("standard deviation") == "dispersion")
    #expect(glossary.firstMatchingSection("unfindable-example-query") == nil)
    #expect(en.matchingTopics("  ").count == en.topics.count)
    #expect(en.matchingTopics("nonexistent-synthetic-query").isEmpty)
  }

  @Test func documentedExampleImportsAnalyzesFillsExportsAndReopens() async throws {
    let csv = try #require(HelpCatalog.sampleDataURL)
    let bytes = try Data(contentsOf: csv)
    for language in [InterfaceLanguage.spanish, .english] {
      let book = try HelpCatalog.load(language: language)
      let inline = try #require(book.topics.first { $0.id == "first-result" }?.sections.first { $0.id == "example" }?.code)
      #expect(inline + "\n" == String(decoding: bytes, as: UTF8.self))
    }
    let directory = FileManager.default.temporaryDirectory.appendingPathComponent("vapula-help-\(UUID())")
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: directory) }
    let package = directory.appendingPathComponent("Primer resultado.vapula")
    let engine = DataEngine()
    _ = try await engine.create(at: package, name: "Primer resultado")
    let input = try await engine.importFile(csv, options: ImportOptions())
    #expect(input.rowCount == 6 && input.columns.count == 4)
    let result = try await engine.analyze(datasetID: input.id, specification: AnalysisSpecification(method: .descriptive, x: "x"))
    #expect(result.validCount == 5 && result.excludedCount == 1)
    #expect(result.metrics["mean"] == 6 && result.metrics["median"] == 6)
    #expect(abs(try #require(result.metrics["sample_sd"]) - sqrt(10)) < 1e-12)
    let impact = try await engine.missingImpact(datasetID: input.id, columns: ["x"], policy: MissingPolicy())
    #expect(impact.affectedCells == 1 && impact.affectedRows == 1 && impact.totalRows == 6)
    let filled = try await engine.transform(datasetID: input.id, operation: .missing(columns: ["x"], action: .mean, policy: MissingPolicy()))
    let after = try await engine.analyze(datasetID: filled.id, specification: AnalysisSpecification(method: .descriptive, x: "x"))
    #expect(after.validCount == 6 && after.excludedCount == 0 && after.metrics["mean"] == 6)
    #expect(abs(try #require(after.metrics["sample_sd"]) - sqrt(8)) < 1e-12)
    let plan = try ReportSelection.plan(project: await engine.snapshot(), workflow: DataWorkflow(), scope: .result(result.id))
    let markdownURL = directory.appendingPathComponent("primer-resultado.md")
    try Reports.writeMarkdown(plan.project, figures: [], to: markdownURL)
    let markdown = try String(contentsOf: markdownURL, encoding: .utf8)
    let pdf = try #require(PDFDocument(data: PDFReport.data(project: plan.project)))
    for text in [markdown, try #require(pdf.string)] {
      #expect(text.contains(result.id.uuidString))
      #expect(text.contains(after.id.uuidString) == false)
    }
    await engine.close()
    let reopened = try await engine.open(at: package)
    #expect(reopened.datasets.count == 2 && reopened.results.count == 2)
    #expect(reopened.results.first { $0.id == result.id }?.metrics["mean"] == 6)
    #expect(try Data(contentsOf: csv) == bytes)
    await engine.close()
  }
}
