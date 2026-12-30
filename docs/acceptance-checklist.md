# Acceptance checklist

Do this on a computer that has never had this setup, following only the runbook. **No box has been signed yet.**

| No. | Test | Passed when | Result | Name and date |
|---|---|---|---|---|
| 1 | Run `check_setup.ps1` | Every line says OK | | |
| 2 | Ask Claude to list the layers of a sample drawing | The list matches AutoCAD | | |
| 3 | Ask Claude to draw a 5 m line in a test drawing and measure it | It measures 5 m | | |
| 4 | Ask Claude to count the walls of a sample Revit model | The number matches a Revit schedule | | |
| 5 | Ask Claude to add one wall in Revit | Revit asks for approval, then shows the wall | | |
| 6 | Reject a change in Revit | Nothing changes in the model | | |
| 7 | Ask Claude to add a 2 m cube in Blender | The cube appears and measures 2 m | | |
| 8 | Build the ground floor of a sample house in Revit | A designer confirms the sizes against the plan | | |
| 9 | Move a wall in Revit with D5 or Lumion connected | The wall moves there too | | |
| 10 | A colleague does tests 1 to 7 without help | They needed only the runbook | | |
