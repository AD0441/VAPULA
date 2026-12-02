# Implemented scope and limitations

This is a functional development cut toward 0.1, not a claim that every item in the supplied order is complete.

Implemented: project create/open/close with automatic atomic metadata save; CSV/TSV/Parquet import and preview; manual delimiter, decimal, date format, header and all-text options; UTF-8/BOM handling; 100-row pages (API maximum 500), search and database sorting; complete numeric/categorical profiles; missing, nonfinite, duplicate-key, range and IQR candidate rules with up to 100 evidence rows; immutable filter/select/rename/TRY_CAST/arithmetic/sort/group versions; CSV/Parquet and provenance PDF/Markdown/CSV export, globally or per result; descriptive, one-sample t, paired t, Pearson, Spearman, Welch, one-way ANOVA, Mann–Whitney, chi-square and scalar OLS; eight chart forms with editable styling and saved per-version configuration; an editable, executable native node canvas with version selection, typed connections, selective execution and undo; versioned cell/row/column editing; missing-value impact previews and mean/median/mode/constant/drop operations; native settings, keyboard commands, light/dark and external ES/EN string catalogs.

Explicit limits:
- At most 256 columns. In-memory numeric analyses refuse more than 200,000 source rows; they do not silently sample. Profiles/aggregated charts use the full data.
- Scatter/line/area show the first 2,000 complete finite pairs, not a representative random sample. Frequency bars show the top 30 categories. Histogram has 5–100 selectable equal-width intervals, omits empty bins, and uses one bin for a constant variable. Boxplot uses type-7 quartiles and observed 1.5-IQR whiskers; outlier points are counted but not drawn.
- Cancellation waits for the current synchronous DuckDB query to finish; successful query work is discarded before commit when cancelled. Progress reports phases, not a fictitious percentage.
- Import always materializes into the project database. Keeping an external reference or optional raw copy is deferred. Large imports/versions can require substantial free disk; no size estimator or compaction UI yet.
- No arbitrary SQL/expression language, joins, Excel, AI, multiple regression, arbitrary executable workflow nodes or plugin execution. PDF report nodes include statistical results, quality findings, provenance and embedded chart PNGs; text is vector, plots are raster. No post-hoc/multiple-comparison correction, exact Mann–Whitney p-values, Welch ANOVA or Fisher exact test.
- Derived columns support arithmetic with one finite scalar. TRY_CAST may create NULLs; a warning asks the user to review the profile. Conversion previews now count new NULLs and show up to five examples; approval is required for losses and is bound to the exact input. Other rounding/precision changes are not detected.
- Scale defaults to unknown and metadata editing is deferred. Type inconsistency is exposed through strict import failures or explicit TRY_CAST/profile comparisons, not a separate per-cell type rule.
- Pearson/Spearman report coefficients and valid n without p-values. Regression reports coefficients, R², residual sum/scale and slope SE; full residual export/diagnostic plots and coefficient confidence intervals are deferred. For constant X or Y, paired analyses explain why the requested coefficient/R² is undefined.
- Existing export destinations are always protected; choose a new name even if the native panel offers replacement. No source can be overwritten through app exports.
- Projects are single-writer. A kernel writer lease rejects another instance, and interrupted sessions are checked before reopening. Recovery may leave an unreferenced table; it is counted and preserved, never silently deleted. Inconsistent metadata is rejected; physical corruption is not repaired. Closing before moving/copying a package is required.
- The interface has a bundled ES/EN presentation catalog with live updates and known diagnostic translation. User names/values are retained. PDF/MD report bodies and unknown technical text may remain mixed; full localization and VoiceOver QA are pending. System dialogs follow macOS language.
- Minimum deployment target is macOS 14. Actual host coverage and distribution-signing limitations are in VALIDATION.md; untested OS versions are not presented as validated.
- Paths containing glob metacharacters (`*?[]{}`) are rejected so DuckDB cannot expand one explicitly selected path into additional files; rename the file/folder before importing.
- In-memory paired statistics use IEEE 754 Double. Very large integers/decimals may lose numerical resolution; raw data and profile distinct/min/max remain in their physical database type. Rescale for numerically sensitive analyses.

- ANOVA requires at least two groups and two finite observations per group, assumes independent errors and equal variances, and rejects zero within-group variance. It does not identify which groups differ. Grouped numeric materialization permits at most 100 groups.
- Mann–Whitney uses an asymptotic bilateral normal approximation with tie and continuity corrections. Small groups receive a warning; identical tied values with zero rank variance fail explicitly. A location interpretation additionally requires comparable distribution shapes.
- Chi-square uses counts of complete categorical pairs, at most 50 levels per variable / 2,500 cells, and no Yates correction. Expected-cell diagnostics are explicit. Sparse tables receive warnings; no exact substitute is claimed.
- A saved workflow supports up to 500 boxes. It executes built-in typed operations; no third-party executable nodes. Removing a branch only removes its boxes; datasets and saved results remain in project history. Completed upstream steps survive a downstream failure/cancellation. Undo and redo restore graph structure/configuration; it does not erase physical versions or result history.
- Missing means NULL, plus optional blank/whitespace text and nonfinite numeric values. Media/median require numeric columns and promote filled columns to DOUBLE; very large integer precision may change. An all-missing column cannot acquire a fabricated mean/median/mode. Mode ties choose the smallest observed value deterministically. Imputation warnings accompany subsequent inference; uncertainty is not adjusted statistically.
- Cell edits and row removal use the immutable table’s physical row identity, including after search/sort. A real column named `rowid` must first be renamed because it shadows DuckDB’s identity. Remove at most 10,000 explicitly identified rows per operation; the native page contains at most 100. Editing is a new version, never an in-place update of the source.
- Report nodes accept up to 32 charts per export. Markdown PNG sidecars must travel with the document. Chart caches are regenerated by executing their box after reopening; layout and parameters persist.
- Chart style must be saved explicitly. Histogram interval changes require data refresh. Color is optional presentation, not a change in results.

- Backward loading is supported for schema-1 projects without workflow fields. Older VAPULA binaries cannot read the new missing/manual transformation cases; reopen those projects with this updated app.

## Integrity stage — 0.1.1

Inspector drafts are preserved by project/node/input version during the session. Normal close/project switching asks to resolve them; forced termination can lose unapplied forms. Applied workflow configuration and completed dataset/result versions are persisted separately. Executing a branch requires resolving its current input-bound drafts.

Report boxes, individual results and ⌘E share one selection plan and scope confirmation. Whole-project export includes historical results and only ready charts; pending chart omissions are explicit. CSV contains metrics, not figures/findings. Profiles remain available in global Markdown; report-node profiles and PDF profile tables are still deferred.

See INTEGRITY-STAGE.md for the actual 69-test/native review coverage and the initial concurrent exit-test failure, process bound and subsequent complete passes. These checks do not certify all keyboard/VoiceOver/theme/language variants, power-loss recovery, network filesystems or macOS 14 execution.

## Usability stage — 0.1.2

The native step list and compatible input menu complement the canvas. HEX errors preserve input and block applying that custom color; low contrast warns without changing a chosen RGB. Built-in chart colors adapt to dark mode; this is not a complete contrast/colour-vision audit. Bounded app figure blocks stay together in PDF.

The 76-test release and real eight-form/PDF/MD review are described in USABILITY-STAGE.md. Minimum-window qualification, full VoiceOver/keyboard-only coverage, extreme/empty data across every form/theme, physical network disconnection and another Mac remain open. One NSTableView reentrancy warning was observed during the first review; no data loss was observed and its cause remains unqualified.

## V2 acceptance — 0.1.3

MD/PDF identify the exporting app version/build from the official bundle. This does not retroactively identify the binary that calculated historical results. Unbundled development/test hosts explicitly report that bundle version is unavailable. V2 closes the controlled synthetic integrity/selection circuit; production-domain representativeness and the wider qualifications in STATUS.md remain separate. See ACCEPTANCE-V2.md.

## Workflow organization — 0.2 development

Custom node names and notes are optional additive metadata. The new build reads older graphs without those fields. Notes describe a workflow step. Duplicates copy applied configuration, notes and incoming connections. Dataset sources refer to the same immutable physical version, while other duplicated steps start pending with fresh output identities and require their own cast-loss review. In-session inspector drafts belong to their original node.

Undo/redo retains up to 60 graph changes during the session. New edits discard the redo continuation, and opening or closing a project resets its history. Dataset and statistical-result history remains in the project. Ascending/descending order is preserved in the preparation form and session drafts. The author confirmed node names/notes, duplication and undo/redo in 6d2. The author subsequently confirmed the ascending/descending sort control in the same build. See CRAFT-0.2-WORKFLOW.md.
