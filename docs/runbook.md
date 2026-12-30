# Runbook

## 1. Before you start

- Windows 11, 64-bit, with 16 GB of memory or more
- Your own Claude account and the Claude desktop app
- Licences for AutoCAD 2027 and Revit 2027
- Rights to install programs

Use the versions in the README. A newer version may work, but it has not been tested.

## 2. Install the programs

1. AutoCAD 2027 and Revit 2027. Open each one once, so that the licence is active.
2. pyRevit 7.0.1
3. Blender 5.3.1
4. Python 3.15 (64-bit), for the current user

## 3. Connect Claude

Do one connection, test it, then do the next.

1. **AutoCAD:** [connectors/autocad/README.md](../connectors/autocad/README.md)
2. **Revit:** [connectors/revit/README.md](../connectors/revit/README.md)
3. **Blender:** [connectors/blender/README.md](../connectors/blender/README.md)

If `claude_desktop_config.json` already has content, **add** the new part under `mcpServers`. Do not replace the file. Keep a copy first.

## 4. Install the skills

Open PowerShell in this folder:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\install_skills.ps1 -Category house
```

```powershell
powershell -ExecutionPolicy Bypass -File scripts\install_skills.ps1 -Category revit
```

## 5. Check everything

```powershell
powershell -ExecutionPolicy Bypass -File scripts\check_setup.ps1
```

Every line should say `OK`. Then do the tests in [acceptance-checklist.md](acceptance-checklist.md).

## 6. Daily use

1. Open the program you need, then the drawing or model.
2. Open Claude and say what you want.
3. Read what Claude plans to do before you approve it.
4. In Revit, save after each approved stage.
5. Start a new Claude session for each house.

## 7. Problems

| What you see | What to do |
|---|---|
| "AutoCAD COM connection failed" | Open AutoCAD. Use the same Windows user and the same rights for both programs. |
| AutoCAD refuses a call | Close dialogs, press Esc in AutoCAD, and try again. |
| No Revit session found | Open Revit with a project. Check that pyRevit is loaded. |
| `revit_busy` | Finish the open command or dialog in Revit. |
| `timeout` in Revit | Changes were undone. Ask for smaller stages. |
| Claude cannot save the Revit model | This is by design. Save it yourself. |
| Blender does not answer | Open Blender and start the MCP add-on. Check port 9876. |
| Blender's window crashes | In Preferences, System, choose OpenGL instead of Vulkan. |
| "STOPPED. This file was changed" | A skill file differs from its checksum. Get a clean copy of this repository. |
| Claude picks the wrong tool | Set `CAD_MCP_TOOL_PROFILE` to `core` or `lean`. |

## 8. Updates

1. Change one program at a time, on a test computer.
2. Do all tests in the acceptance checklist.
3. Update the version in the README, the connector folder and `check_setup.ps1`.
4. If skills or rules changed, run `python scripts/build_manifests.py`.
5. Write it in `CHANGELOG.md` and commit.

If an update fails, go back to the last commit and reinstall those versions.

## 9. Safety

- Work on a copy of client files.
- Never put passwords, keys or client files in this repository.
- Keep the Revit agent policy on `ask`.
