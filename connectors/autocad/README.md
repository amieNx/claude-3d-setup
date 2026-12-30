# AutoCAD connection (best-cad-mcp 1.7.2)

Source: https://github.com/LokmenoWer/best-cad-mcp (MIT)

1. In PowerShell, in this folder:

   ```powershell
   py -3.15 -m pip install --require-hashes -r requirements.txt
   ```

   Every package has a fixed version and a fingerprint, so a changed file is refused.
2. Create the folder `C:\CAD\AutoCAD-Claude`.
3. Copy the part from `claude_desktop_config.example.json` into Claude's settings file, and correct the path to `cad-mcp.exe`.
4. Restart Claude.
5. Open AutoCAD with a test drawing and ask: "Check the CAD environment, including AutoCAD."

Read [the session rules](../../docs/windows-com-session-rules.md) first. Most problems come from them.

`tool-profiles.json` lists the tools in each profile. The setting is `CAD_MCP_TOOL_PROFILE`; we use `core`.
