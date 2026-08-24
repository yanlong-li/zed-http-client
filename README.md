# HTTP Client for Zed

A language extension for editing and running `.http` and `.rest` HTTP request files in Zed.

The extension is named **HTTP Client** and uses the marketplace-compatible ID `http-client`.

## Features

- Syntax highlighting, request separators, request names, and outline entries.
- An inline `Run` runnable for every request.
- Bundled tasks to run one request, all requests, or select an environment.
- A companion CLI for variables, environments, response handlers, redirects, and response output.

`.http` is used by several editors and tools. This extension does not claim ownership of the format; it implements a practical compatibility subset for HTTP request files, including selected JetBrains HTTP Client conventions.

## Installation

### Development extension

Run `zed: install dev extension` in Zed and select the repository root, the directory containing `extension.toml`. Do not select `languages/http` or `grammars/http`.

The first grammar build may download grammar tooling. Check the Zed log if installation does not finish.

### Running requests from Zed

The HTTP language package includes its runnable task templates. No project-level `.zed/tasks.json` configuration is required. Open a `.http` file and use the inline run action next to a request, or run `HTTP Client: run all requests in file` from Zed's task runner. Task output is revealed automatically.

The runnable uses the standalone `http-client` CLI. Install it once for the current user from a CLI checkout:

```powershell
cargo install --path crates/cli
http-client --help
```

If the inline action reports that `http-client` is not recognized, restart Zed after installing it so Zed refreshes its `PATH`. The task is supplied by the extension; only the external request executor needs to be installed.

## CLI integration

`languages/http/tasks.json` is bundled with the extension, so users never create `.zed/tasks.json` themselves. It invokes `http-client run "$ZED_FILE" --line "$ZED_ROW"` for the inline action.

Run `HTTP Client: select environment` from Zed's task runner to select an environment interactively. The CLI stores the chosen name in `.http-client-env` at the project root. An explicit `--env` value has priority, then `HTTP_CLIENT_ENV`, then `.http-client-env`; no environment is selected by default.

JSON, XML, and GraphQL bodies are injected into their corresponding Zed language grammars for syntax highlighting and structural parsing. Multipart and URL-encoded bodies receive HTTP-aware highlighting, but their field syntax is not validated by a separate grammar.

The extension provides language integration only. WebSocket support and custom request UI are not included.

See [PUBLISHING.md](PUBLISHING.md) for marketplace submission details.
