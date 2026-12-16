# VAPULA Help

Generated from bundled resources. Edit Help-es.json / Help-en.json and run script/export_help.py.

[Español](es.md)

## Getting started

- [Get your first result](#first-result)
- [Find your way around and change language](#orientation)

## How to use VAPULA

- [Create a project and import data](#import)
- [Inspect and search data](#inspect)
- [Build and run a workflow](#workflow)
- [Filter, convert, and prepare columns](#prepare)
- [Correct cells and add or remove data](#edit)
- [Handle missing values](#missing)
- [Review quality and inspect evidence](#quality)
- [Choose and run an analysis](#analyze)
- [Create and style a chart](#charts)
- [Export a report](#reports)
- [Export data and back up a project](#export-data)

## Glossary

- [Data and statistics glossary](#glossary)

## Troubleshooting

- [Troubleshoot common problems](#troubleshooting)

## Data and requirements

- [Formats, requirements, and limits](#requirements)
- [Where data is stored and how to work offline](#storage)

<a id="first-result"></a>

## Get your first result

Import six synthetic observations and calculate a mean. No project knowledge or coding is required.

[Demo CSV](../../Sources/VapulaCore/Resources/vapula-help-example.csv)

<a id="first-result-purpose"></a>

### What VAPULA does

VAPULA lets you import tables, review issues, prepare data versions, run statistical tests, and create charts and reports. The box workflow shows how each output was produced. All calculations run on your Mac.

Open this guide from the macOS Help menu → “VAPULA Help” (⌘?). The header’s ? button opens Getting started; the inspector’s ? button opens the current task. Use “Search help” (⌘F) or “Glossary” to find terms. The system menu may be named Ayuda when macOS uses Spanish. Enter a term and press Return to open the first match, or select another topic from the list. “On this page” expands the sections of longer pages.

This is a 0.2 development release. The documented features are available; Data and requirements describes limits and outstanding qualification.

<a id="first-result-example"></a>

### Example: six rows, one missing value

Choose “Save example data…” and select an easy-to-find folder, such as Documents. The CSV uses comma-separated fields and a decimal point; x is empty for id=3. The numbers have no physical units.

```csv
id,group,x,y
1,A,2,3
2,A,4,5
3,A,,7
4,B,6,9
5,B,8,11
6,B,10,13
```

<a id="first-result-steps"></a>

### From file to result

1. In the main window, choose “New project…” (⌘N). In “Create VAPULA project”, save a project named Primer resultado.vapula in a local folder. System dialog buttons follow the macOS language.

2. Choose “Import data…” (⌘I) and open vapula-help-example.csv from the folder you selected.

3. In “Import data”, leave “Delimiter” as “Automatic”, “Decimal” as “Point”, and “Header” on. Leave “All columns as text” off. Choose “Update preview” and check that there are four columns: id, group, x, y. Choose “Import”.

4. Select the imported data box and choose “Analyze” in the toolbar. In “Inspector”, set “Test” to “Descriptive statistics” and “Variable X” to x. Choose “Run step”.

5. Open the “Result” tab in the lower pane. Check 5 valid observations, 1 excluded observation, “Mean” = 6, “Median” = 6, and “Sample standard deviation” ≈ 3.162278.

<a id="first-result-result"></a>

### What was saved

The project now contains the imported source, its original dataset version, and the result with its settings and provenance. Completed operations are saved automatically inside Primer resultado.vapula. An external report is created only when you export it.

### Related topics

- [Fill the missing value](#missing)

- [Export a report](#reports)

- [Interpret the mean and standard deviation](#glossary-dispersion)

<a id="orientation"></a>

## Find your way around and change language

Recognize the library, canvas, inspector, and preview pane.

<a id="orientation-panes"></a>

### The four work areas

- “Library” on the left contains “Workflow steps”, “Sources”, and “History”. Use it to select a box or an earlier dataset version.

- The central canvas shows boxes and connections. The selected box determines which settings and output you see.

- “Inspector” on the right configures the selected box. Its ? button opens the guide for that operation.

- “Preview” at the bottom has “Data”, “Result”, “Chart”, and “Report” tabs. Select the tab that matches the output.

<a id="orientation-settings"></a>

### Change language and appearance

1. Open “Settings” using the gear button or ⌘,. Under “Language”, choose “Español” or “English”. Help follows the interface language without restarting.

2. Under “Appearance”, choose “System”, “Light”, or “Dark”.

3. If a pane is hidden, use “Panels”: “Library” (⌥⌘1), “Preview” (⌥⌘2), or “Inspector” (⌥⌘3).

<a id="orientation-language"></a>

### Labels that retain another language

This guide preserves visible labels. Conditions such as equal and types such as DOUBLE appear that way in both languages. User column, box, and file names are not translated. Some report text and technical errors may still appear in Spanish. System menus and dialogs follow the macOS language.

### Related topics

- [Build and run a workflow](#workflow)

- [What a box or version means](#glossary-workflow)

<a id="import"></a>

## Create a project and import data

Starting point: a CSV, TSV, or Parquet file and a local folder with free space.

<a id="import-import-steps"></a>

### Import a table

1. Create a project with “New project…” (⌘N), or open one with “Open project…” (⌘O). Project packages use the .vapula extension.

2. Use “Import data…” (⌘I) and select a file. You can also drop a file onto the window while a project is open.

3. Review “Delimiter”, “Decimal”, “Header”, and “All columns as text”. For a common regional CSV, use “Semicolon” with decimal “Comma”. The date format field accepts patterns such as %d/%m/%Y for 31/12/2026. Text options do not reinterpret a Parquet schema.

4. Choose “Update preview” after changing options. The preview shows up to 20 rows and detected types. Check column boundaries and numeric types.

5. Choose “Import” and wait for the operation to finish. Select the imported box and open “Data”. Choose “Compute full profile” in the inspector to review the entire dataset version.

<a id="import-import-result"></a>

### Result and location

The data is materialized in the database inside Primer resultado.vapula, or your chosen project. The source file remains unchanged, and its original path is not needed to reopen the project. A second literal copy of the original CSV is not kept in the package.

### Related topics

- [Import fails or everything appears in one column](#troubleshooting-import-fails)

- [Formats and limits](#requirements)

<a id="inspect"></a>

## Inspect and search data

Starting point: a data box or an executed preparation version.

<a id="inspect-inspect-steps"></a>

### Inspect a version

1. Select the box and open “Data”. Each page shows up to 100 rows; “Previous” and “Next” navigate through matches.

2. Type in “Search” and press Return or the magnifying-glass button. Search covers all columns in the dataset version. To see everything again, clear the field and search again.

3. Click a column header to sort the view. This viewing order does not create a dataset version. To keep an ordering in the workflow, use “Prepare” → “Sort”.

4. For a data box, choose “Compute full profile” in the inspector; “Data” → “Compute profile” is also available in the menu bar. Expand a column name to see valid, missing, distinct, center, and extreme values where applicable.

<a id="inspect-inspect-result"></a>

### Interpret what you see

Pagination and search are viewing tools. They do not reduce the data used by an analysis box: create a filtered dataset version first to analyze selected rows. A profile covers the whole dataset version, not only the 100 visible rows.

### Related topics

- [Create a filtered or sorted version](#prepare)

- [Understand a profile](#glossary-profile)

<a id="workflow"></a>

## Build and run a workflow

Starting point: at least one imported data box.

<a id="workflow-workflow-steps"></a>

### Add, connect, and run boxes

1. Select the box that will supply the input. Choose “Prepare”, “Missing”, “Quality”, “Analyze”, or “Chart” in the toolbar, or use the box’s + button to choose a compatible next step.

2. Check the input in the inspector. “Change input…” offers compatible boxes without dragging connections. You can also connect canvas ports. A report box accepts analysis, quality, and chart outputs; it does not take a data table directly.

3. Complete the settings and use the task button, such as “Create version”, “Run step”, or “Update chart”. “Run selected step” (⌘Return) runs the selected box and its dependencies; “Run pending steps” (⌘R) processes pending workflow steps.

4. Check for “Result available” and inspect the output tab. When an input changes, its descendants need to run again. An earlier output may remain visible while a box is pending.

<a id="workflow-organization"></a>

### Organize, duplicate, and undo changes

- Drag a box body to move it. “Fit to canvas” (⌘0) fits the workflow again. “Workflow steps” lets you select without using the canvas; ⌥⌘↑ and ⌥⌘↓ move between steps.

- “Workflow” → “Name and notes…” lets you enter “Custom name” and “Notes”. Choose “Save details”. An empty name restores the automatic title; names allow 180 characters and notes allow 2,000.

- “Duplicate node” (⌘D) copies applied settings, notes, and incoming connections. A duplicated source uses the same physical version. Other copies start pending and generate their own outputs. Unapplied drafts are not copied.

- “Undo workflow change” (⌘Z) and “Redo workflow change” (⇧⌘Z) restore up to 60 graph changes during the session. They do not erase physical dataset versions or saved results. Opening or closing a project resets this undo history.

- “Remove branch” removes a box and its descendants from the workflow. Saved data and results remain in history. “Save workflow” (⌘S) saves graph organization; completed operations are saved automatically.

### Related topics

- [A box has no input or shows an earlier output](#troubleshooting-pending)

- [Drafts and versions](#glossary-draft)

<a id="prepare"></a>

## Filter, convert, and prepare columns

Starting point: select the data box to transform. Each operation creates a new dataset version.

<a id="prepare-prepare-steps"></a>

### Create a transformation

1. Choose “Prepare” and check the input. Under “Operation”, choose a transformation; select “Column” where needed.

2. Complete the fields described below. Use a decimal point in numeric parameter fields, for example 2.5.

3. Choose “Create version”. Inspect rows and columns under “Data” and connect analyses to the new box. The input remains available in “History”.

<a id="prepare-operations"></a>

### Available operations

- “Filter”: set “Condition” and “Value”. The options retain these labels: equal, notEqual, greater, less, contains (text), and isNull (no Value field). Example: x greater 5 keeps x=6,8,10 from the help CSV.

- “Select columns”: check the columns to keep. To remove a column, leave it unchecked and create the version.

- “Rename”: enter “New name”. Avoid empty or duplicate names.

- “Change type”: choose VARCHAR (text), DOUBLE (floating-point number), BIGINT (integer), or DATE (date). Review the new and existing NULL counts and failed examples before applying. Value loss requires confirmation; the preview does not detect every rounding change.

- “Derived column”: select add, subtract, multiply, or divide under “Arithmetic”, enter a finite numeric constant, and set “New name”. This combines one column with one constant; arbitrary formulas are not supported.

- “Sort”: choose “Ascending” or “Descending” under “Direction”. Missing values go last.

- “Group and aggregate”: set “Group by”, the column, and “Aggregation”: count, mean, sum, minimum, or maximum. The output has one row per group rather than one row per observation.

### Related topics

- [Data types and conversion](#glossary-types)

- [New NULLs appear after conversion](#troubleshooting-cast)

<a id="edit"></a>

## Correct cells and add or remove data

Starting point: select a dataset version and open the Data tab.

<a id="edit-edit-steps"></a>

### Edit while preserving the source

1. To correct a cell, double-click it. You can also select one row and use “Edit” → “Correct a cell…”. Set “Column”, enter “New value” or enable “Leave as NULL”, and choose “Create version”.

2. To add a row, use “Edit” → “Add row…”. Complete the fields. With “Empty fields as NULL” enabled, empty fields become missing values. Choose “Create version”.

3. To add a column, use “Edit” → “Add column…”. Set “Column name” and “Type”. Choose “Initialize as NULL” or provide a compatible “Initial value”, then create the version.

4. To remove rows, select them in the table—use ⌘ for nonadjacent rows—and choose “Edit” → “Remove selected rows…”. Review the row count and choose “Create version”. To remove columns, use “Prepare” → “Select columns”.

<a id="edit-edit-result"></a>

### Check the correction

The correction box and new version should show the expected value or count. Rows retain their identity within the version after searching or sorting. If a column is named rowid, rename it before editing. You can return to the input through “History”.

### Related topics

- [Resolve several missing values at once](#missing)

- [Immutable versions](#glossary-workflow)

<a id="missing"></a>

## Handle missing values

Starting point: a data box containing NULLs, blank text, or nonfinite numbers.

<a id="missing-missing-steps"></a>

### Fill or remove missing values

1. Select the input box and choose “Missing”. Check only the columns you want to handle. “Numeric only” is in the columns menu.

2. Under “Values to treat”, decide whether to enable “Include empty or whitespace-only text” and “Include NaN and infinities”. NULL always counts as missing.

3. Choose an “Action”: “Mean”, “Median”, “Mode”, “Specified value”, “Remove affected rows”, or “Remove affected columns”. Mean and median require numeric columns. For a specified value, fill in “Replacement value”.

4. Wait for “Impact before applying” counts. Review affected cells and rows. Choose “Apply and create version”.

5. For the original help CSV, check only x and choose “Mean”. One cell in six rows should be affected. Analyze x from the new box: n=6, mean=6, no excluded observations, and sample standard deviation ≈2.828427.

<a id="missing-missing-caution"></a>

### Before interpreting the result

Imputation fills data from observed values; it does not recover a lost measurement. It can reduce spread and change associations. VAPULA preserves warnings in later analyses but does not statistically adjust for that uncertainty. Mean and median promote the output to DOUBLE; very large integers may lose precision.

An entirely missing column has no observed mean, median, or mode. Use a justified value or remove it. Mode ties use the smallest observed value according to the data type. Removing affected rows drops any row affected in the selected columns; removing affected columns drops selected columns that contain missing values.

### Related topics

- [NULL, NaN, and imputation](#glossary-missing)

- [Review quality before correcting](#quality)

<a id="quality"></a>

## Review quality and inspect evidence

Starting point: a dataset version to review before analysis.

<a id="quality-quality-steps"></a>

### Find candidates for review

1. Select the input and choose “Quality”. Review the rules for missing values, nonfinite numbers, blank text, and IQR outlier candidates.

2. If appropriate, select key columns for duplicates or enable a range with “Minimum” and “Maximum”. Enter numeric limits using a decimal point. Check the column name displayed next to the limits: the range applies to that column.

3. Choose “Audit quality” and open “Result”. For a rule with candidate rows, choose “View evidence”: up to 100 examples are shown.

4. Decide whether each finding is an error in your context. Make corrections in a new box and run quality again on that output to verify the change.

<a id="quality-quality-result"></a>

### What is retained

Findings are saved in the project with their dataset version. Detection does not change the table or establish an error. The 100 evidence rows are examples; the count refers to the rule applied to the version. Findings can be included in PDF or Markdown reports. A results CSV does not export those evidence rows.

### Related topics

- [Interpret IQR and outliers](#glossary-outliers)

- [Correct data](#edit)

<a id="analyze"></a>

## Choose and run an analysis

Starting point: a reviewed dataset version and a statistical question.

<a id="analyze-analyze-steps"></a>

### Configure and save a result

1. Select the input and choose “Analyze”. Set “Test” according to the questions below.

2. Choose “Variable X” and, where required, “Variable Y”. Chi-square uses “Categorical variable X” and “Categorical variable Y”. For group comparisons, choose “Group variable” and, when shown, two distinct values for “Group A” and “Group B”.

3. For a one-sample t test, enter “Reference mean μ0 (decimal point)”. For tests that offer it, choose “Significance level α” before inspecting the result. Read the test assumptions.

4. Choose “Run step”. Under “Result”, check valid and excluded counts, metrics, and “Method, assumptions and warnings”. The result and its provenance are saved in the project.

<a id="analyze-methods"></a>

### Which test answers your question

- “Descriptive statistics”: summarizes one numeric variable with n, mean, median, quartiles, and spread. This is the recommended starting point.

- “One-sample t”: compares a mean with a reference. “Paired-sample t”: compares X−Y measured on the same units; uses complete pairs.

- “Welch t · two groups”: compares means of two independent groups without requiring equal variances. “One-way ANOVA”: compares two or more means assuming independence, comparable variances, and approximately normal residuals. It requires at least two finite values per group; it does not identify which groups differ and has no post-hoc tests.

- “Mann–Whitney U”: compares distributions in two independent groups using ranks. Its p-value is a two-sided approximation with tie and continuity corrections; it is not exact and does not always compare medians.

- “Chi-square test of independence”: assesses association between categories using counts. Review low expected counts; there is no Yates correction or Fisher exact alternative.

- “Pearson correlation” measures linear association; “Spearman correlation” measures monotonic rank association. They report a coefficient and n without a p-value. Association does not establish causation.

- “Simple linear regression” fits Y = intercept + slope × X. It reports R² and residual metrics; multiple regression, coefficient intervals, and complete residual diagnostics are not included.

<a id="analyze-interpret"></a>

### Interpret results carefully

A p-value does not measure effect size, practical importance, or the probability that the null hypothesis is true. Review magnitude, intervals where available, units, study design, sample size, and warnings. There is no automatic multiple-testing correction. An error or undefined metric requires a data review; it is not replaced by zero.

### Related topics

- [p, α, confidence intervals, and effect sizes](#glossary-inference)

- [Read a regression](#glossary-regression)

- [Row and group limits](#requirements-limits)

<a id="charts"></a>

## Create and style a chart

Starting point: select an executed dataset version.

<a id="charts-chart-steps"></a>

### Create the figure

1. Choose “Chart”. In the inspector set “Type”: “Histogram”, “Vertical bars”, “Horizontal bars”, “Scatter”, “Line”, “Area”, “Boxplot”, or “Lollipop”. Choose “X” and, for scatter, line, or area, a numeric “Y”.

2. Choose “Update chart” and open the “Chart” tab below. For the help CSV, a histogram of x uses five finite values from the original input.

3. Under “Design”, choose a “Palette” or a “Custom” color. “HEX color” accepts six digits, such as #256A8A. Fill in “Chart title” and axis labels; empty fields use automatic labels.

4. Adjust “Show grid”, “Shape”, “Size”, “Line width”, or “Show points” where available for that chart type. For a histogram, set between 5 and 100 bins.

5. Choose “Apply and update chart” to save the style and refresh data. “Update chart” also applies it in this inspector. Export the figure through a PDF or Markdown report.

<a id="charts-chart-limits"></a>

### What each chart represents

- Histogram: equal-width bins, omitting empty ones; a constant variable produces one bin. Bars and lollipop charts show frequencies for up to the 30 most common categories.

- Scatter, line, and area: the first 2,000 complete finite pairs, without random sampling. Lines and areas are sorted by X. Do not assume they represent the entire dataset.

- Boxplot: type-7 quartiles and whiskers at observations within 1.5 IQR. Outliers are counted but their individual points are not drawn.

- After reopening, styling persists and the chart is regenerated by running its box. Styling changes presentation, not data or metrics.

### Related topics

- [Include charts in a report](#reports)

- [A chart is missing or its color is not applied](#troubleshooting-chart)

- [Bins, HEX, and whiskers](#glossary-chart)

<a id="reports"></a>

## Export a report

Starting point: at least one executed analysis, quality finding, or chart.

<a id="reports-report-steps"></a>

### Choose content, format, and destination

1. For an individual analysis, select its box. To combine outputs, add “Report”, check “Outputs to include” in the inspector, and choose “Update report”. Only analysis, quality, and chart outputs can be connected.

2. Use “Data” → “Export report…” (⌘E). Export is also available in a result or the “Report” tab. Review “What to include”: the selected box, an individual result, or “Whole project”, depending on where you started.

3. Under “Format”, choose “PDF”, “Markdown + images”, or “Results CSV”. Check counts of results, findings, and charts, and any excluded pending charts. Exporting does not execute drafts.

4. Choose “Choose destination…”. Select a folder and a new filename. VAPULA protects existing files even if the system dialog offers to replace them. Save using the system dialog.

5. Open the file in the selected folder. For the first example, confirm that the report includes the descriptive result for x, 5 valid observations, 1 excluded observation, and mean 6. Also check the dataset version, provenance, and warnings; report body text may use mixed languages.

<a id="reports-formats"></a>

### What each format includes

- PDF: selectable text and charts embedded as PNGs. No external image files are needed. Charts are raster images; text is vector-based.

- Markdown: an .md file plus associated PNG images when charts are included, using relative links. Move or share the document and images together, preserving names and relative locations.

- Results CSV: metrics from executed analyses, using technical keys. It contains no charts, findings, or dataset rows. Use data CSV or Parquet export for the data table.

- Whole-project export includes historical results and findings, plus ready charts in the workflow. A report box limits scope to its connections. Calculated profiles are available in global Markdown; profile tables in PDF and report boxes are not yet implemented. Up to 32 charts can be included per report.

### Related topics

- [Export the data table](#export-data)

- [I cannot save or content is missing](#troubleshooting-export)

- [Understand provenance](#glossary-provenance)

<a id="export-data"></a>

## Export data and back up a project

Starting point: select exactly the dataset version you want to share or preserve.

<a id="export-data-export-data-steps"></a>

### Save a table outside the project

1. Select the box or dataset version and check its rows and columns under “Data”. A table search does not limit this export.

2. Under “Data”, use “Export” → “CSV…” or “Parquet…”; the menu bar also provides “Data” → “Export CSV…” and “Export Parquet…”.

3. Choose a folder and a new filename. Open the generated file or import it into another project, then check counts and values. CSV is a text table; Parquet preserves column types. Neither preserves the full workflow or result history.

<a id="export-data-backup"></a>

### Back up and reopen all work

1. Wait for any operation to finish. Resolve drafts when prompted and use “Save workflow” (⌘S). Close the project with “Close project” before copying or moving it.

2. In Finder, copy the complete .vapula package to your backup folder. Do not copy only manifest.json or data.duckdb. Do not manipulate internal lock or recovery files.

3. Open the copy with “Open project…” and verify versions, results, and workflow. Run chart boxes to regenerate figures. Open projects from this version with a compatible VAPULA version; older binaries do not understand every new operation.

### Related topics

- [Recover an interrupted session](#troubleshooting-recovery)

- [Where data is stored](#storage)

<a id="glossary"></a>

## Data and statistics glossary

Use ⌘F in help to find a term. Spanish equivalents and keys used in CSV files or reports are included.

<a id="glossary-workflow"></a>

### Box, workflow, input, version / Caja, flujo, entrada, versión

A box is a canvas step; a workflow is its graph of connections. An input is the version or output supplied to a step. An immutable dataset version is a saved table that is not overwritten: each transformation creates another. These appear in the canvas, Inspector, and History. Select the correct version before interpreting or exporting results.

<a id="glossary-draft"></a>

### Draft, pending, previous output / Borrador, pendiente, salida anterior

A draft preserves unapplied form changes during the session. An unconfigured state means parameters are missing; a pending state means recalculation is needed. An available-result state identifies an executed output. These states appear in the inspector. A visible previous output may not represent current settings. Forced termination can lose unapplied drafts.

<a id="glossary-types"></a>

### Physical type, scale, cast / Tipo físico, escala, conversión

Physical type describes storage: VARCHAR text, BIGINT integer, DOUBLE approximate numeric value, DATE date. It appears in import preview, profiles, and type conversion. Measurement scale is conceptual (nominal, ordinal, or numeric); a 1/2 code is not continuous simply because it is an integer. Metadata editing is not yet available. TRY_CAST attempts conversion and produces NULL for incompatible values; review new NULLs and possible precision changes.

<a id="glossary-missing"></a>

### NULL, NaN, infinity, imputation / Valores ausentes e imputación

NULL means a missing value, not zero or the literal text "NULL". NaN is an undefined numeric result; ±Inf are infinities and are not finite values. They appear in Data, profiles, and warnings. Missing-value policy may also include empty or whitespace-only text. Imputation fills a missing value using a mean, median, mode, or constant; uncertainty about the lost measurement remains.

<a id="glossary-profile"></a>

### Profile, valid, excluded, distinct / Perfil, válidos, excluidos, distintos

A profile summarizes each column over the whole version. n or Valid observations counts values used; in a paired test it counts complete pairs. Excluded observations fail the analysis requirements, such as missing or nonfinite values; other categories may also be excluded in a two-group comparison. Distinct counts different values, not rows. Check result counts rather than assuming they equal the table total.

<a id="glossary-center"></a>

### Mean, median, mode / Media, mediana, moda

Mean is the sum divided by n; median is the center of sorted values; mode is the most frequent observed value. They appear in profiles, descriptive statistics, and missing-value handling. In the original example, x has mean and median 6. Mean and median use x’s units; the mean is sensitive to extreme values.

<a id="glossary-dispersion"></a>

### Spread, SD, variance, range, SE / Dispersión, DE, varianza, rango, error estándar

Sample standard deviation (desviación estándar muestral; sample_sd, SD; DE in Spanish) describes observation spread using divisor n−1; it has the variable’s units. Sample variance (sample_variance) is its square, in squared units. Range is maximum minus minimum. Standard error (standard_error, SE) describes estimator uncertainty, not data spread. These appear in results and reports. In the original example, SD=√10≈3.162278; it is not the standard error.

<a id="glossary-outliers"></a>

### Quartiles, IQR, outliers / Cuartiles, IQR, atípicos

Q1 and Q3 are the 25th and 75th percentiles using type-7 interpolation. IQR=Q3−Q1 spans the central half. The outlier-candidate rule flags values outside [Q1−1.5×IQR, Q3+1.5×IQR]. These appear in descriptive results, quality findings, and boxplots. An outlier candidate may be valid; do not remove it solely because it is flagged.

<a id="glossary-inference"></a>

### Hypothesis, p, alpha, CI / Hipótesis, p, α, IC

H0 is the test’s reference hypothesis. A two-sided p-value (p_two_sided) or test p-value (p_value) describes data incompatibility with H0 under the assumptions; it ranges from 0 to 1. Alpha (α) is the chosen threshold, such as 0.05. p<α is interpreted under that decision rule, not as proof of practical importance or causation. It is not the probability that H0 is true.

A confidence interval (CI; IC in Spanish) appears as lower and upper limits (ci_lower, ci_upper) where the method provides one. A 95% CI comes from a procedure with 95% coverage under repeated sampling and its assumptions; it does not assign a probability to the fixed parameter. Difference intervals retain the variable’s units.

<a id="glossary-tests"></a>

### t, F, χ², U, z, degrees of freedom / Estadísticos y gl

t compares a difference with its standard error; F compares between-group and within-group variation in ANOVA; χ² compares observed and expected counts; U summarizes ranks between two groups; corrected z standardizes U with tie and continuity adjustments. These are test statistics, not effect sizes. Degrees of freedom (df; gl in Spanish) determines the reference distribution; Welch df can be noninteger. These appear in results, reports, and CSV.

<a id="glossary-difference"></a>

### A−B, X−Y, μ0 / Diferencias y media de referencia

Difference A−B compares group means in the selected order; a positive value means A exceeds B. A paired t test uses X−Y for the same units; swapping variables changes the sign. μ0 is the one-sample t test’s reference mean, in X’s units. These appear in settings, titles, and results. Sign depends on ordering, not whether an effect is desirable.

<a id="glossary-effects"></a>

### Cohen d, eta squared, Cramér’s V, rank-biserial / Tamaños de efecto

Cohen d, d_z, and d_av standardize differences by a standard-deviation scale; they are not interchangeable: d_z uses paired differences, while d_av uses a scale based on both groups’ variances. They are unitless and their sign follows comparison order. Eta squared (eta_squared) is between-group SS / total SS, from 0 to 1, in ANOVA. Cramér’s V (cramers_v), from 0 to 1, measures categorical association without direction. Rank-biserial correlation A−B (rank_biserial_a_minus_b), from −1 to 1, summarizes rank dominance between groups. These appear in results and CSV; practical importance depends on context.

<a id="glossary-anova"></a>

### SS, MS, groups, grand mean / Componentes de ANOVA

SS (sum of squares) measures variation: ss_between across groups and ss_within within groups. MS (mean square) divides each SS by its df; F=ms_between/ms_within. SS and MS use squared variable units. groups counts groups, grand_mean is the observation-weighted overall mean, and minimum_group_n is the smallest group n. These appear in ANOVA results and reports; a global F does not identify differing pairs.

<a id="glossary-expected"></a>

### Expected counts, cells, corrections / Frecuencias esperadas y correcciones

In chi-square, an expected count is the count under independence, not a percentage. minimum_expected, expected_below_5, expected_below_1, and expected_below_5_fraction summarize small cells; the last is a fraction from 0 to 1. rows and columns count categories, not observations. Low expected counts limit the approximation. yates_correction=0 means Yates correction was not applied. In Mann–Whitney, tie_groups and tied_observations count ties, while continuity_correction documents the statistic adjustment. These appear in metrics and CSV; corrections cannot fix an unsuitable study design.

<a id="glossary-correlation"></a>

### Pearson r, Spearman ρ / Coeficientes de correlación

r (pearson_r) measures linear association; ρ (spearman_rho) measures monotonic rank association. Both range from −1 to 1 and are unitless. Sign indicates direction; zero does not rule out every relationship. They appear in results and reports; VAPULA does not calculate their p-values. A constant variable can make the coefficient undefined.

<a id="glossary-regression"></a>

### Slope, intercept, R², residuals / Métricas de regresión

Slope is the change in Y per unit X, in Y/X units. Intercept is fitted Y at X=0, which may be outside the observed range. R² (r_squared) summarizes the proportion of Y variation explained by this line in the fitted data; it does not establish causation or guarantee external prediction.

A residual is observed minus fitted Y. residual_sum_squares sums squared residuals (Y² units); residual_sd is residual scale (Y units); slope_se is the slope standard error (Y/X). These appear in simple linear regression results and reports. Constant Y can make R² undefined. Complete diagnostic plots and full residual export are not yet available.

<a id="glossary-chart"></a>

### Bin, frequency, whisker, HEX, PNG / Términos de gráficos

A bin groups histogram values by equal width; frequency is its observation count or a category count. Boxplot whiskers reach observations within 1.5 IQR of the quartiles; they need not be the minimum and maximum. HEX encodes an RGB color in six digits, such as #256A8A. PNG is a raster image used in reports. These appear in styling, figures, and export. Color does not change metrics; enlarging a PNG cannot recover unlimited detail.

<a id="glossary-provenance"></a>

### Provenance, SHA-256, Markdown, Parquet / Procedencia y formatos

Provenance links sources, versions, settings, and results to trace how an output was produced. SHA-256 is a fingerprint of the imported file; it helps compare content but does not establish scientific validity. Markdown (.md) is structured text with image links. CSV/TSV are comma/tab-separated text tables; Parquet is a typed binary table format. These appear in import, the inspector, and reports. An exported file does not replace the .vapula package for resuming all work.

<a id="glossary-design"></a>

### Observation, group, variable, pairs / Observación, grupo, variable, pares

An observation is a measured unit, usually a row; a variable is a characteristic, usually a column. A group is a category used to compare observations. Complete pairs have finite X and Y in the same row. These appear in import and analysis. In the help CSV, id identifies six rows and group separates A/B; row 3 is not a complete pair because x is missing. Repeated measurements on one person are not automatically independent observations.

<a id="glossary-assumptions"></a>

### Independence, normality, homoscedasticity / Supuestos estadísticos

Independence means observations do not determine one another under the study design; it cannot be verified by looking at a table alone. Approximate normality concerns the distribution relevant to a test: differences for paired t tests, for example, and residuals for ANOVA. Homoscedasticity means comparable error spread across levels or fitted values. These assumptions appear in analysis guidance and reports; VAPULA explains them but does not automatically certify them. Violations can affect p-values and interval validity.

<a id="glossary-ranks"></a>

### Ranks, ties, monotonic association / Rangos, empates, asociación monótona

A rank is a value’s position in a sorted sample. Equal values are ties and receive average ranks. This differs from Range=maximum−minimum in descriptive statistics. A monotonic relationship tends to increase or decrease consistently without necessarily being a straight line. These concepts appear in Spearman and Mann–Whitney. Many ties limit information; a high correlation does not establish causation.

<a id="glossary-duplicates"></a>

### Key, duplicate, finding, evidence / Clave, duplicado, hallazgo, evidencia

A key is a chosen column or combination used to identify records. A duplicate repeats that key under the rule, but may be valid when the key does not distinguish repeated measurements. A finding is a detected candidate; its evidence shows up to 100 rows for review. These appear in Quality and reports. Check context and key choice before removing data; detection does not change the table.

<a id="glossary-metric-keys"></a>

### Metric keys in CSV / Claves de métricas

Technical keys stay the same when language changes: mean, median, minimum, maximum, and range name their descriptive metrics; mean_x/mean_y are means of included pairs; sample_mean is the sample mean; n_pairs counts complete pairs; n_a/n_b and mean_a/mean_b describe selected groups. mean_difference is the difference defined by the test, while difference_sd is the standard deviation of paired differences. reference_mean or hypothesized_mean is μ0. difference_ci_lower/upper are difference CI limits. These appear in CSV and sometimes reports; redundant aliases may be hidden on screen. Also consult the inference, effect-size, ANOVA, and regression entries.

### Related topics

- [Choose an analysis](#analyze)

- [Export results with provenance](#reports)

<a id="troubleshooting"></a>

## Troubleshoot common problems

Start with what you see on screen. Keep a closed-project backup before attempting data recovery.

<a id="troubleshooting-import-fails"></a>

### I cannot import, or I see only one column

1. Check that the file is CSV, TSV, or Parquet and text is UTF-8. Excel (.xlsx) is unsupported: export it to CSV or Parquet first.

2. Adjust delimiter, decimal separator, and headers in the import dialog, then choose “Update preview”. For ; with decimal comma, use “Semicolon” and “Comma”. If type conflicts persist, import with “All columns as text” and convert later while reviewing new NULLs.

3. If the path contains * ? [ ] { }, rename the file or folder. Check read access and free space for the project, versions, and temporary files. Retry and verify columns and row count after import.

<a id="troubleshooting-pending"></a>

### A box has no input or shows an earlier result

1. Select the box and check “Not configured”, “Pending”, or “Review configuration”. Enable Inspector or Preview from Panels if hidden.

2. If the input is unavailable, choose “Run input” or run the previous box. Check “Change input…” and connection compatibility.

3. Resolve drafts by applying them with the task button or choosing “Discard this draft” if they are no longer needed. Run again and verify “Result available” and the refreshed output.

<a id="troubleshooting-cast"></a>

### Conversion produced NULLs or changed numbers

1. Return to the input version in “History” and inspect values and type. The source and earlier versions are preserved.

2. Adjust import formatting or the conversion target type. Check new NULL counts and examples before confirming. The preview does not detect every DOUBLE rounding or precision change.

3. Create another version and calculate its profile. Check valid and missing counts and expected examples; connect analyses to the corrected version.

<a id="troubleshooting-statistics"></a>

### Variables are missing, analysis fails, or counts differ

1. If there are no numeric variables, check whether you imported everything as text. Convert to DOUBLE or BIGINT and review the impact. If a mean or correlation is undefined, check sample size, variation, and finite values.

2. For comparisons, choose two distinct groups with enough observations. ANOVA needs at least two finite observations per group. Review low-expected-count warnings for chi-square.

3. Check input version, complete pairs, missing values, and excluded categories. Searching the Data tab does not filter an analysis. If a row limit is exceeded, explicitly create a justified filtered version or use another tool; VAPULA does not silently sample. Run again and confirm counts and warnings.

<a id="troubleshooting-chart"></a>

### A chart is missing, unchanged, or has an invalid color

1. Select the chart box and choose “Update chart”. After reopening, settings persist but figures must be regenerated. For paired charts, choose compatible X and Y.

2. If Color HEX disables the button, enter six digits such as #256A8A. A low-contrast warning recommends another color or palette; it does not change your choice automatically. Choose “Apply and update chart”.

3. Check the figure in its tab and review its scope: first 2,000 pairs or 30 categories depending on type. A dataset with no valid values may not produce a figure.

<a id="troubleshooting-export"></a>

### I cannot save, or a report is incomplete

1. Check “What to include” and format. Use PDF or Markdown for charts or findings; CSV contains analysis metrics only. Run pending boxes and update the report before exporting. Whole-project scope also includes historical results.

2. Choose a new filename, a writable folder, and sufficient free space. If the macOS save button remains disabled, reselect the folder; you can use ⇧⌘G, enter the folder path, and press Return.

3. Open the generated file in the selected folder. If Markdown images are missing, restore associated PNGs and preserve relative links. PDF profile tables are not implemented: calculate the profile and use whole-project Markdown instead.

<a id="troubleshooting-recovery"></a>

### A project is in use or closed unexpectedly

1. Only one instance can write a project. Close the other instance or its project, then reopen. Do not delete internal lock, session, or database files.

2. After interruption, VAPULA checks consistency when reopening. If “Interrupted session: project verified” appears, read the count and continue from the last complete step. Additional unreferenced tables are preserved.

3. Check dataset versions and a known result. Unapplied drafts may have been lost. If inconsistency or corruption prevents opening, preserve the package and restore a closed-project backup; the app does not repair physical corruption.

<a id="troubleshooting-cancel"></a>

### Cancellation is slow, or the app will not close

Choose “Cancel” once and wait: the current synchronous query must finish before uncommitted work is discarded. Progress phases are not percentages. Earlier completed steps remain saved. If “An operation is in progress” appears, return to the app and wait or cancel; then check the last completed step before closing.

### Related topics

- [Limits and pending features](#requirements)

- [Create a complete backup](#export-data-backup)

<a id="requirements"></a>

## Formats, requirements, and limits

The documented features require no account, Python, R, or online services.

<a id="requirements-requirements"></a>

### Requirements and permissions

The published build targets Apple Silicon with a minimum deployment target of macOS 14. Execution on the minimum version and another Mac still needs validation. This development distribution is ad-hoc signed; Developer ID signing and notarization are pending. If macOS blocks it, verify its source and consult the repository’s distribution instructions; do not disable system-wide protections.

You need read access to source files and write access to project and export folders. Select locations through native dialogs and respond to macOS file-access prompts. The documented tasks do not require camera, microphone, or location access. End users do not need development components installed.

<a id="requirements-formats"></a>

### Supported files

- Input: UTF-8 CSV and TSV with or without BOM, and Parquet. Text delimiters: automatic, comma, semicolon, tab, or pipe. Decimal point or comma; optional date format. Convert Excel files outside VAPULA.

- Projects: .vapula packages. Data output: CSV or Parquet. Reports: PDF, Markdown with PNGs, and metrics CSV. Arbitrary SQL, scripts, third-party nodes, and plugins are not executed.

<a id="requirements-limits"></a>

### Limits that affect use

- Up to 256 columns. Visible tables use 100-row pages; import preview shows up to 20 rows. Profile and descriptive queries cover the entire version.

- Analyses that materialize numeric observations in memory reject inputs over 200,000 rows without automatic sampling. Grouped materialization allows up to 100 groups; chi-square allows up to 50 levels per variable and 2,500 cells.

- Up to 500 boxes per workflow; undo retains 60 session changes. Row removal accepts up to 10,000 identified rows per operation; normal selection uses 100-row pages. Quality evidence shows up to 100 examples per finding.

- Scatter, line, and area show the first 2,000 pairs; frequency charts show up to 30 categories; histograms have 5–100 bins; reports allow up to 32 charts. These limits do not imply representative sampling.

- DOUBLE uses floating-point precision. Very large integers and decimals can lose resolution in numeric analyses. Each version needs additional storage; there is no size estimator or interface for compaction.

<a id="requirements-pending-features"></a>

### Development release status

The canvas, preparation, editing, missing-value handling, ten statistical methods, eight chart forms, and reports are implemented within the limits above. There is no multiple regression, table joining, post-hoc testing, multiple-comparison correction, exact Mann–Whitney, or Fisher exact test. PDF/report-box profiles, metadata editing, full regression diagnostics, and complete report localization remain pending.

This help does not certify a complete VoiceOver, contrast, window-size, extreme-data, or cross-macOS review. The documented visible options are built into this development release; no extra experimental modules need downloading.

### Related topics

- [Privacy and storage](#storage)

- [Recover from a problem](#troubleshooting)

<a id="storage"></a>

## Where data is stored and how to work offline

Your project contains the work; reports are saved only where you choose to export them.

<a id="storage-storage"></a>

### Project data and preferences

The project is stored where you choose when creating it. Its .vapula package contains data.duckdb (data and versions) and manifest.json (metadata, workflow, and results), plus session files where needed. Treat it as one unit and close it before copying or moving it. Language and appearance settings are stored locally in VAPULA’s macOS preferences.

Sources are materialized into the database without changing the original file. Example data and reports are saved to your selected destination. Keep Markdown PNGs with the document. Inspector drafts and undo/redo belong to the session and are not a backup.

<a id="storage-offline"></a>

### Offline and account-free

Importing local files, preparation, analysis, charting, exporting, and this help work offline. There is no telemetry, online AI, or automatic updater. No account is requested. Voluntary external links, such as Ko-fi or GitHub, open a browser and may require Internet. If you choose a folder synced by another service, that service manages synchronization outside VAPULA.

Use complete local copies for work and backups. Only one instance can write a project. To share results without handing over all data, review report scope before exporting; whole-project exports can include historical results.

### Related topics

- [Back up a complete project](#export-data-backup)

- [Review report scope](#reports)
