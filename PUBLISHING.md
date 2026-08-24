# Publishing to the Zed Extension Marketplace

This project can be tested as a development extension before marketplace submission. Marketplace publication is a pull request to the official `zed-industries/extensions` repository.

## Required preparation

1. Create a public GitHub repository and push the extension at a reproducible commit.
2. Add a root `LICENSE` file. This project uses MIT.
3. Keep all user-facing extension text and repository documentation in English.
4. Test the submitted commit manually in Zed, including grammar installation, request runnables, environment selection, and error handling.
5. Use a unique, descriptive, kebab-case extension ID.

## Important ID restriction

The Zed publishing requirements prohibit extension IDs containing `zed` or `extension`. This extension uses `http-client`, which is descriptive and does not contain either prohibited term. Verify that the ID remains unclaimed in the registry immediately before submitting. The display name remains `HTTP Client`.

The marketplace already has HTTP-related extensions, so the pull request should clearly explain this extension's request-file parsing, environment handling, selected response-handler compatibility, and inline request runnables. Acceptance is not guaranteed when functionality substantially overlaps an existing extension.

## Submit the extension

Fork and clone the marketplace repository, including its submodules:

```powershell
git clone https://github.com/<your-account>/extensions.git
cd extensions
git submodule update --init --recursive
git submodule add https://github.com/<your-account>/<your-repository>.git extensions/<extension-id>
```

Add an entry to the marketplace repository's root `extensions.toml`. The key, repository path, and extension's `extension.toml` version must match the marketplace rules. Then run:

```powershell
pnpm install
pnpm sort-extensions
git add extensions.toml extensions/<extension-id>
git commit -m "Add <extension-id> extension"
git push
```

Open a pull request against `zed-industries/extensions`. A pull request should change exactly one extension. Read the current official requirements before opening the PR:

- https://zed.dev/docs/extensions/publishing/prerequisites
- https://zed.dev/docs/extensions/publishing/license-requirements
- https://zed.dev/docs/extensions/publishing/publishing-guide

## Task execution

The HTTP language package includes `languages/http/tasks.json`, so users do not need to create a project-level `.zed/tasks.json`. The inline runnable invokes the separately installed `http-client` executable. This is similar to Rust runnables invoking Cargo: the task is bundled by the language extension, while the external tool remains an installation prerequisite.

## Architecture review before submission

This repository is a pure language extension: grammar, language configuration, runnables, and task templates. Request parsing and execution are provided by the separate HTTP Client CLI repository. This avoids Rust extension and deprecated slash-command concerns for marketplace submission.

WebSocket support is intentionally deferred and is not part of this release.
