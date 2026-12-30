# Claude 3D setup

Connects Claude to AutoCAD, Revit and Blender, so a designer can go from a plan to a 3D house with less manual work. A designer still checks every result.

**New computer? Follow [docs/runbook.md](docs/runbook.md) from top to bottom.**

## What is here

| Folder or file | What it is |
|---|---|
| [docs/runbook.md](docs/runbook.md) | Installation, daily use, updates and problems |
| [docs/architecture.md](docs/architecture.md) | How the parts work together |
| [docs/acceptance-checklist.md](docs/acceptance-checklist.md) | Tests to sign before handing over |
| [docs/windows-com-session-rules.md](docs/windows-com-session-rules.md) | Rules for AutoCAD |
| [docs/revit-timeouts.md](docs/revit-timeouts.md) | Rules and time limits for Revit |
| [connectors/](connectors) | Setup and exact versions of each connection |
| [skills/](skills) | 97 skills in five groups, with checksums |
| [knowledge-base/](knowledge-base) | Design and licence rules, with a version number |
| [scripts/](scripts) | Check the setup, install skills, renew checksums |
| [.env.example](.env.example) | Every setting and its default |
| [LICENSES.md](LICENSES.md) | Who made each part and what is allowed |

## Tested versions

| Program | Version |
|---|---|
| Windows | 11 Pro |
| AutoCAD | 2027.1.1 (26.0.156.0) |
| Revit | 2027 (27.4.0.31) |
| pyRevit | 7.0.1.26312 |
| Blender | 5.3.1 |
| Blender MCP add-on / Claude extension | 1.0.3 / 1.0.1 |
| Python (for the AutoCAD connector) | 3.15.3 |
| best-cad-mcp | 1.7.2 |

These versions run together on one computer. **Installing from this repository on a second, empty computer has not been tested yet.** Do that before handing it over.

## Not included

- Program licences and Claude accounts. Each company needs its own.
- Client drawings, models and pictures.
- The HTML walkthrough scripts. They still fit one house only and will be added when they work for any house.
- D5 Render or Lumion setup. The live connection from Revit has not been tested yet.
