---
name: browser-usage
description: Browser inspection and interaction for verifying rendered web UI during development.
relatedTo: [agent-browser]
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Verify rendered UI and interactions with agent-browser. Source inspection and passing tests do not prove the page renders correctly.

## Procedure

### 1. Claim your own session

The default session is one browser shared by every agent on the machine. Another agent can navigate away from your page mid-task. Ask agent-browser for a worktree-scoped session id and pass it to every command:

```bash
agent-browser session id --scope worktree --prefix "ui-verify-<agent-name>"
agent-browser --session <session-id> open http://localhost:3000/page
```

Replace `<session-id>` with the returned ID in every command. Do not rely on shell environment persistence between tool calls.

### 2. Run the verification loop

After a UI change, rebuild or wait for the watcher, confirm the page is served, and exercise the changed states. Check errors, capture the rendered result, and Read the screenshot. Fix any findings and repeat the affected checks.

### 3. Snapshot before you interact

Refs come from the accessibility snapshot. Take a new snapshot after every navigation, state change, or DOM update:

```bash
agent-browser --session <session-id> open http://localhost:3000/page
agent-browser --session <session-id> snapshot -i
agent-browser --session <session-id> click @e3
agent-browser --session <session-id> snapshot -i
```

### 4. Inspect rendered state

```bash
agent-browser --session <session-id> get styles "h1"
agent-browser --session <session-id> console
agent-browser --session <session-id> errors
agent-browser --session <session-id> network requests
agent-browser --session <session-id> eval 'document.title'
```

Wrap the `eval` payload in single quotes and use double quotes for strings inside it:

```bash
agent-browser --session <session-id> eval '(() => { const testRows = document.querySelectorAll("[data-test]");
return testRows.length; })()'
```

Quoting keeps the payload together; it is not a permission or trust boundary.

### 5. Fill a form

```bash
agent-browser --session <session-id> snapshot -i
agent-browser --session <session-id> fill @e2 "test value"
agent-browser --session <session-id> press Tab
agent-browser --session <session-id> snapshot -i
```

### 6. Wait for async work

Wait for the expected result rather than a fixed delay. Use network-idle waits only for pages that become quiet:

```bash
agent-browser --session <session-id> click @e5
agent-browser --session <session-id> wait --text "Saved"
agent-browser --session <session-id> snapshot -i
```

### 7. Open hidden content

Dropdowns and modals stay hidden until triggered. Click the trigger, then re-snapshot for refs to the visible elements.

### 8. Capture the result

```bash
agent-browser --session <session-id> screenshot --annotate /tmp/component-state.png
```

Read the file after you capture it. The annotation overlay shows element refs on the rendered page.

### 9. Verify the finished feature visually

When the feature work is done, capture the final state without the annotation overlay and Read the image file:

```bash
agent-browser --session <session-id> screenshot /tmp/<feature>-done.png
```

The screenshot enters your context as an image only when you Read it. Inspect it for what text output cannot show: alignment, spacing, overlap, clipping, contrast, and broken styles. Fix what looks wrong, then capture again.

## Setup and edge cases

### Test responsive layouts

Only when the feature changes layout behavior:

```bash
agent-browser --session <session-id> set viewport 375 812
agent-browser --session <session-id> screenshot --annotate /tmp/mobile.png

agent-browser --session <session-id> set viewport 1280 800
agent-browser --session <session-id> screenshot --annotate /tmp/desktop.png
```

### Trust the local certificate

A locally hosted app often serves HTTPS with a self-signed certificate the browser refuses. For localhost or a private IP address, pass `--ignore-https-errors` on every command:

```bash
agent-browser --session <session-id> --ignore-https-errors open https://localhost:3000/page
```

Never pass the flag to a public host. It disables certificate validation.

### Install

```bash
npm install -g agent-browser
agent-browser install
```

Check the installed binary and browser before installing. Preserve the project's existing pinned version.

## Guardrails

- Never assume a rendered component is correct from source code alone.
- Never use Lightpanda for visual verification. It has no rendering engine. Scripted Playwright test suites MAY target it through CDP.
- Do not assume a test session has the user's cookies or auth state. Authenticate the isolated session using the project's test setup.
- Browser sessions share the host's 3-job limit with other work; use the budget assigned to this task. Close your session when finished.
