# AutoCAD session rules (Windows COM)

Claude reaches AutoCAD through Windows COM. The connector attaches to an AutoCAD that is **already open**. It does not start AutoCAD.

## Rules

1. **Open AutoCAD first**, wait until it is ready and licensed, then ask Claude to work.
2. **Use the same Windows user** for AutoCAD and Claude. COM cannot reach another user's session, so it does not work from a service or a scheduled task under another account.
3. **Use the same rights.** Do not run one of them "as administrator" and the other normally.
4. **Close open dialogs and finish the current command.** AutoCAD refuses outside calls while it is busy.
5. **One Claude session per drawing.** Each Claude session starts its own copy of the connector. Two copies editing one drawing can overwrite each other.
6. **Keep the PC unlocked and signed in** during long work.
7. **Save a copy** of the drawing before Claude edits it.

## Limits in best-cad-mcp 1.7.2

| What | Limit |
|---|---|
| Retry when a selection is refused | 10 tries, 0.35 seconds apart |
| Wait for AutoCAD to become idle | 5 seconds by default, 2 to 8 seconds for some actions |
| Database query | 5 seconds by default, 60 seconds at most |

These come from the connector's own code. Rules 2, 3, 4 and 6 are normal Windows COM behaviour.

## Large drawings

- Scan with the summary option first, and ask for details of single areas only.
- Split big edits into small steps, and check the drawing after each step.
- After any edit, scan again. Old object handles may no longer be right.

## If it does not connect

Run `scripts/check_setup.ps1`, or ask Claude: "check the CAD runtime environment, including AutoCAD".
The message "AutoCAD COM connection failed" normally means that AutoCAD is closed, or that rule 2 or 3 is broken.
