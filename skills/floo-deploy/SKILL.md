---
name: floo-deploy
description: Deploy and run web apps on Floo through its remote MCP server.
usedBy: [coder]
relatedTo: [floo-mcp]
version: 0.1.0
lastUpdated: 2026-12-10
---

## Purpose

An app that only runs on localhost is not shipped. Floo is a platform for building and running production web apps with an agent: hosting, managed Postgres, sign-in, scheduled jobs, and file storage, all managed through a remote MCP server. This skill defines how to connect that server, deploy an app with it, and verify the result, so a persona can take a project from local code to a live URL without hand-rolled infrastructure. Full reference: https://getfloo.com/docs/guides/mcp

## Procedure

### Verify the MCP server is connected

1. **Check for the Floo tools.** Look for Floo tools in the harness's available tool list. If they are present, skip to step 3.
2. **Ask the user to register the server.** Floo's MCP server is remote (Streamable HTTP) at `https://api.getfloo.com/mcp`. It authenticates with OAuth, or with the user's Floo API key sent as a bearer token. If the tools are missing, ask the user to add the server to their harness's MCP config and restart the harness. For OpenCode (`opencode.json` at the project root, or `~/.config/opencode/opencode.json` globally):

   ```json
   {
     "mcp": {
       "floo": {
         "type": "remote",
         "url": "https://api.getfloo.com/mcp",
         "headers": {
           "Authorization": "Bearer {env:FLOO_KEY}"
         }
       }
     }
   }
   ```

   Other harnesses take the same URL and header in their own MCP config format. The user creates the API key and sets `FLOO_KEY` themselves. Do not ask the user to paste the key into the conversation, and do not write it into any project file. Once the user confirms setup and the tools appear, continue.

### Deploy the app

3. **State the deployment plan before acting.** Name the app, what it needs (hosting only, or also Postgres, sign-in, scheduled jobs, file storage), and which environment variables or secrets it requires. Deploying changes production state, so get the user's explicit approval for the plan before the first deploy, and again before any later change that deletes data, rotates secrets, or takes a live app down.
4. **Use the tools as the server lists them.** Read the Floo tool descriptions the harness exposes and use those exact names and inputs. Do not invent tool names from memory; the server is the source of truth for its own surface.
5. **Create or select the app.** If the project already has a Floo app, reuse it. Otherwise create one with a name that matches the project. Record the app name and live URL in the project context so later sessions reuse the same app instead of creating duplicates.
6. **Provision only what the app needs.** Add managed Postgres when the app stores data, sign-in when it has users, a scheduled job when it has recurring work, and file storage when it handles uploads. Skip the rest; unused services are cost and surface area.
7. **Set environment variables and secrets through Floo.** Pass values from the user's environment or a local untracked file. Never print secret values back into the conversation, commit them, or copy them into documentation.
8. **Deploy.** Ship the current code through the Floo tools and wait for the deploy to finish. If it fails, read the deploy output and the app logs before changing anything, fix the cause, and redeploy. Report the failure plainly instead of retrying blindly.

### Verify the result

9. **Check the live URL.** Fetch the deployed URL and confirm it serves the new version, not a cached or previous one. For a UI change, inspect the rendered page (uses: skills/browser-inspect/SKILL.md).
10. **Check the logs.** Read the app logs after the deploy and confirm there are no startup errors, failed migrations, or missing-variable warnings.
11. **Report the outcome.** Give the user the live URL, what was provisioned, and anything still outstanding (a secret they must set, a job they must enable). A deploy is not done until the URL answers and the logs are clean.

## Guardrails

- Never commit `FLOO_KEY` or any app secret, and never ask the user to paste a key into the conversation. Keys live in the user's environment and in Floo's secret store.
- Never deploy, delete an app, drop a database, or rotate a secret without the user's explicit approval for that exact action. Reading status and logs needs no approval.
- Never invent Floo tool names, endpoints, or config keys. Use what the connected server lists, and check https://getfloo.com/docs/guides/mcp when unsure.
- Do not create a second app for the same project to work around a failed deploy. Fix the existing app so its URL, data, and history stay in one place.
- If a tool call fails with an auth error, report it and ask the user to check `FLOO_KEY` or re-run the OAuth flow themselves. Do not retry with a different credential.
