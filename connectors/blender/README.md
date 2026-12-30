# Blender connection

Source: https://www.blender.org/lab/mcp-server/ (GPL-3.0-or-later)

It has two parts. Both are needed.

| Part | Version | Where |
|---|---|---|
| MCP add-on | 1.0.3 | In Blender |
| Blender extension | 1.0.1 | In the Claude desktop app |

1. Install the add-on in Blender 5.3.1 and enable it.
2. Install the Blender extension in Claude's settings.
3. In Blender, open Preferences, System, and turn on "Allow Online Access". Then start the server in the add-on, or turn on its auto-start. It listens on `localhost`, port 9876.
4. Ask Claude: "List the objects in my Blender scene."

One request may take up to 300 seconds. Long rendering should run in the background.

The add-on runs code from Claude inside Blender with your Windows rights. Use it only on a trusted computer, and do not open port 9876 to the network.
