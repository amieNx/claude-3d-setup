# Revit rules and time limits (pyRevit 7.0.1)

| What | Limit |
|---|---|
| Time limit of one run (`timeout_s`) | 300 seconds by default, 3600 at most |
| When time runs out | The run stops and its changes are undone (error `timeout`) |

**Important:** the limit stops Python code only. It cannot stop one long Revit operation. A very large join, regeneration or file load keeps Revit busy until it ends.

## How to avoid freezes on large models

1. Build in stages: walls, then floors, then doors and windows. Never the whole house in one run.
2. Do a dry run first. It shows the changes and undoes them.
3. For counting or reading, filter by category and level. Do not read the whole model.
4. Raise `timeout_s` only for work that is known to be slow.
5. If Claude reports `revit_busy`, finish the open command or dialog in Revit and try again.

## Approval and saving

- The agent policy is `ask`: Revit shows each change and a person approves it. Keep it this way.
- Claude **cannot save, synchronise or export** the model. The user saves after each approved stage.
- Each approved change is one undo step named "Agent: ...".
