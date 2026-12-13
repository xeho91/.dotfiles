# OpenCode shell-call evidence in reports

## Idea

Make it easy to inspect the command and output behind a validation result in an assistant report. For the TUI, use a command or panel rather than an inline Markdown link.

## Local PoC

The prototype at [the TUI plugin spike](opencode-shell-call-links/README.md) loads and opens a panel with `/shell-calls`. It displays assistant shell commands and captured output.

The PoC identifies a call by its tool-call ID within the active session. The session message ID plus tool-call ID is a reliable composite key, but a command scoped to the active session should only need the tool-call ID. A `shellID` is not consistently exposed for assistant shell calls.

## Findings and limits

- The documented TUI plugin API has no link-handler hook. Clicking a Markdown link uses the default URL opener, not a plugin panel or route.
- There is no documented hook to edit a completed assistant response. The experimental idle hook can admit synthetic input for another model turn, but that adds latency and cost and is not a simple post-response footer hook.
- Remote-session behavior has not been tested.

## Possible next step

If revisiting this, add `/shell-call <tool-call-id>` to find one call in the active session and show its command and output in a popup. Reports could include call IDs as plain-text references; they should not be presented as links to an in-app popup.

## References

- [TUI plugins](https://opencode.ai/docs/build/plugins/cli/)
- [Plugin overview](https://opencode.ai/docs/build/plugins/)
- [TUI link click handling](https://github.com/anomalyco/opencode/blob/dev/packages/tui/src/app.tsx)
- [GUI link handlers](https://opencode.ai/docs/build/plugins/gui/)
