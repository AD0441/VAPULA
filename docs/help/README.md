# Maintaining VAPULA help

The authoritative help is bundled in `Sources/VapulaCore/Resources/Help-es.json` and `Help-en.json`. `HelpCatalog` loads the selected interface language; `{{Spanish UI key}}` placeholders resolve through `InterfaceText` and `Interface.en.json`. Keep visible raw labels such as `equal` and `DOUBLE` verbatim. User names and example values are never translated.

Keep topic IDs, section IDs, order, related destinations, paragraph/step/bullet counts, example code, warnings, prerequisites, and results equivalent in both languages. IDs are navigation targets, not translated strings. The native help window provides task navigation, search, glossary links, and a Save example data action. Inspector and import/report help buttons route to a topic through `HelpNavigation`.

After editing either guide or control labels, run:

```sh
python3 script/export_help.py
python3 script/export_help.py --check
# After bundling:
python3 script/export_help.py --check --bundle dist/VAPULA.app
./script/test.sh -c release
```

The Markdown files here are generated repository copies; do not edit them directly. The same synthetic CSV is bundled for the app and used by the acceptance test. Tests check both catalogs, resolvable labels and links, search behavior, matching example text, and a complete import → descriptive result → mean imputation → selected report → reopen circuit. They do not certify the rendered interface or prove comprehension by a new user.

Manual verification after staging the app: open Help from the welcome screen and a loaded project, switch language while Help is open, use Cmd-F, test topic/section links, open each family’s contextual help, save the example to a new filename, then follow Getting started and Export a report. Review at minimum light/dark and the minimum help-window size. Record actual results and any blocked checks in a dated validation note; preserve historical evidence.
