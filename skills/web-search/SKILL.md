---
name: web-search
description: Web search and page fetch.
relatedTo: [tinyfish]
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Find and read external sources. Use native fetch for known pages and TinyFish for search or fetch fallback. CLI reference: https://docs.tinyfish.ai/cli/commands

## Procedure

### Choose the surface first

1. Use local files and the conversation when they answer the question. Fetch a known URL with the host's native tool. Search when the relevant page is unknown. TinyFish setup is needed only when the chosen operation uses it.

### Prepare TinyFish when needed

2. **Check for the CLI.** Resolve it through the project's tool manager, then `command -v tinyfish`. If missing, give the user the setup command:

   ```bash
   npm install -g @tiny-fish/cli
   ```

   Do not install it on the user's behalf. Preserve an existing pinned version.

3. **Check authentication.** Run `tinyfish auth status`. If no valid key is available, ask the user to run `tinyfish auth login`. In a non-interactive task, return the setup gap.

### Search

4. **Run the search.** Read results after each query and reassess after at most 3 query refinements. Respect the service's rate limit.

   ```bash
   tinyfish search query "best React state management libraries"
   ```

   Add hints when the question is geo- or language-specific:

   ```bash
   tinyfish search query "best pho in Saigon" --location "Vietnam" --language "en"
   ```

5. **Read results.** The default JSON includes titles, URLs, and snippets. Fetch the primary pages needed to support the answer; a snippet may omit qualifications.

### Fetch

6. **Fetch with TinyFish** when native fetch fails or returns no useful content:

   ```bash
   tinyfish fetch content get "https://example.com/article"
   ```

   One call accepts up to 10 URLs. The server fetches them in parallel.

7. **Read the content.** Inspect each result's `final_url`, date, and `text`. Check `errors`; partial success does not prove every requested URL was fetched.

8. **Adjust extraction when needed.** Use `--links`, `--image-links`, or `--format html` when markdown omits required structure. Use `--per-url-timeout-ms 45000` for slow sites.

### Ground the answer

9. **Cite sources.** Link the evidence for external claims and preserve its qualifications. Distinguish supported facts from inference.

## Guardrails

- Use search and fetch for plain reading, not the browser-driving `tinyfish agent run` command.
- Never guess or invent URLs. Search first when the address is unknown.
- Never fetch more pages than the answer needs. Every page adds context cost.
- If a command fails with an auth error, run `tinyfish auth status` and report the result. Do not run `tinyfish auth login` or `tinyfish auth set` on your own.
