# Architecture

```mermaid
flowchart LR
  P[AutoCAD plan] --> C
  U[Designer] <--> C[Claude desktop app]
  C <-->|best-cad-mcp, Windows COM| A[AutoCAD]
  C <-->|pyRevit MCP| R[Revit]
  C <-->|Blender MCP, port 9876| B[Blender]
  S[Skills and knowledge base] --> C
  R -->|live sync, not tested yet| D[D5 or Lumion]
```

Everything runs on the designer's computer. Claude itself runs online: what it reads from a drawing or model is sent to the Claude service.

## The three connections

| | AutoCAD | Revit | Blender |
|---|---|---|---|
| Connector | best-cad-mcp | Built into pyRevit | Claude extension and Blender add-on |
| How it talks | Windows COM | pyRevit agent inside Revit | Local port 9876 |
| Must be open first | AutoCAD | Revit | Blender, with the add-on started |
| Time limit | Short waits and retries | 300 s per run, up to 3600 s | 300 s per request |
| Who saves | User or Claude | **User only** | User or Claude |
| Approval | In Claude | In Claude, then in Revit | In Claude |

## Which program does what

- **Revit** holds the master model for drawings and 3D.
- **AutoCAD** gives the starting plan.
- **Blender** prepares light and pictures in the background.
- **D5 or Lumion** makes the final realistic pictures and video.

## How skills load

Only names and short descriptions are read at the start. Claude opens a full skill when a task needs it. Two things keep this small:

1. **Skill groups.** Install only the group you need. `house` has 22 skills instead of 95 for Blender.
2. **AutoCAD tool profile.** `core` shows 212 tools, `lean` 115 and `full` 323. The lists are in `connectors/autocad/tool-profiles.json`.

`skills/index.json` is a small overview. Each group has its own manifest with a checksum for every file.
