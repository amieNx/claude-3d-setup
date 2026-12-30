# Revit connection (pyRevit 7.0.1)

Source: https://github.com/pyrevitlabs/pyRevit

The MCP server is part of pyRevit, so no extra bridge or add-in is needed.

1. Install pyRevit, then open Revit and check that the pyRevit tab is there.
2. Copy the part from `claude_desktop_config.example.json` into Claude's settings file. If `pyrevit` is not found, use the full path: `C:\\Program Files\\pyRevit-Master\\bin\\pyrevit.exe`.
3. Install the `revit` skill group (see the runbook) and turn on user skills in the pyRevit agent settings.
4. Keep the agent policy on `ask`.
5. Restart Revit and Claude, open a sample project and ask: "Describe my open Revit model."

pyRevit has nine skills of its own: revit-scripting, pyrevit-library, modeling, views, drawings, scheduling, family-editing, revit-files and extension-authoring. They are updated with pyRevit and are not copied here.

Read [the Revit rules and time limits](../../docs/revit-timeouts.md).
