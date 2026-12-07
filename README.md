# Stack for Zed

Language support for the Stack platform: bilingual Russian/English syntax highlighting, snippets, navigation, completion, diagnostics, and formatting through [Stack Language Server](https://github.com/Stonum/stack-lang-server).

- **Stack sources and reports:** `.prg`, `.hdl`, `.rpt` and uppercase equivalents; highlighting, brackets, indentation, and outline.
- **Templates and embedded SQL:** tagged strings with `${…}` expressions, SQL keywords, parameters, and Stack table references.
- **Resources and dictionaries:** `.rx` variants and `.xdic`, including Unicode XML names.
- **Standalone SQL:** the shared Stack language server handles `.sql` files when Zed's SQL extension is installed.
- **19 Stack snippets:** Russian prefixes such as `Функция`, `ВыборПо`, `буф`, and `выполнить`; Tab moves between editable fields.

See [CHANGELOG.md](CHANGELOG.md) for changes.

## Installation

Open Zed's Extensions page, search for **Stack**, and select **Install**. Catalog installation uses a prebuilt extension. If Stack is not listed yet, use the manual installation instructions below.

The extension finds the language server in this order:

1. `lsp.stack-lang-server.binary.path` in Zed settings.
2. `stack-lang-server` in the worktree's PATH.
3. The release pinned in [server-release.json](server-release.json), currently [v0.8.5](https://github.com/Stonum/stack-lang-server/releases/tag/v0.8.5).

Automatic downloads support **Windows x64 and Linux x64**. Other platforms require a compatible local server. Downloads are verified with SHA-256; a verified cached binary is reused without network access.

### Manual installation

For development, testing, or installation before catalog availability, clone this repository, run **zed: install dev extension**, and select the repository root. Zed builds the extension and downloads the grammars pinned in [extension.toml](extension.toml). This installation method requires Rust with the `wasm32-wasip2` target:

```sh
rustup target add wasm32-wasip2
```

## Configuration

Most Stack files need no additional settings. For a local server, merge the relevant settings from [examples/settings.json](examples/settings.json) into your project's `.zed/settings.json` and change `binary.path`. Remove the `binary` block to use PATH or automatic download.

Use a plain absolute executable path without embedded quotes, including when it contains spaces. Put command arguments in `binary.arguments`. `binary.env` overrides the inherited shell environment; PATH discovery happens before those overrides. Restart Zed after changing PATH.

Set `lsp.stack-lang-server.initialization_options.ini_path` to a `stack.ini` path when needed, then restart the language server. The default empty string selects workspace discovery. The server discovers workspace roots and file watchers at startup. Zed can start a separate server for each worktree; for cross-root navigation, give each session the same `stack.ini` with all source directories listed under `[AppPath]`. Restart the server after changing workspace roots or `stack.ini`.

### File associations

To recognize `.rpt_*`, `.pa`, and `.pa_*` reports and arbitrary `.rx` variants, add these filename globs to your Zed settings:

```json
{
  "file_types": {
    "Stack": ["*.[rR][pP][tT]_*", "*.[pP][aA]", "*.[pP][aA]_*"],
    "Stack Resource": ["**/*.[rR][xX]*"]
  }
}
```

Narrow the resource glob if your project contains unrelated `.rx` files. Default resource suffixes include `.rx`, `.rx_api`, `.rxz`, `.rxi`, `.rxe`, `.rx_z`, and `.rx_b2b`, with uppercase variants. Dictionaries use `.xdic`/`.XDIC`. The extension does not claim ordinary `.xml` files.

A case-insensitive `#!stack` first line or a report header starting with two Form Feed characters also identifies a Stack file. Neither marker is required when the filename matches. Report names and Form Feed markers use strong emphasis; section names use the label style. Colors depend on the theme.

### Resources, dictionaries, and SQL

Install Zed's **SQL** extension to register the SQL language. Stack sources, resources, dictionaries, and SQL use the same `stack-lang-server` settings and server session within a worktree.

[examples/stack-project.json](examples/stack-project.json) contains project settings for resource associations, resource/dictionary indentation, and using Stack as the sole SQL language server and formatter. Merge its entries into `.zed/settings.json`; combine `file_types` entries with any report associations above. Resource indentation defaults to 3 spaces, dictionary indentation to 4.

### CodeLens

The extension enables server CodeLens support by default. To display lenses, set Zed's `code_lens` setting:

```json
{
  "code_lens": "on"
}
```

Zed also supports `"menu"` for code actions and `"off"` to disable requests. Remove any older `initialization_options.lens_enabled: false` override and restart the server to enable lenses. Stack uses `editor.action.goToLocations` for navigation and standard LSP progress notifications for indexing.

### SQL conversion actions

These actions are included in the pinned v0.8.5 download. If you use a configured local binary or PATH, update that server to v0.8.5 or later.

Select query text and run **editor: toggle code actions** to convert Stack table references to/from PostgreSQL or MS SQL names, or replace field brackets with double quotes. With an empty selection the action covers the document. Only actions that change the text are shown; a request processes one selection.

The default schema is `stack`. Override it with `lsp.stack-lang-server.initialization_options.sql_transform_namespace` and restart the server. PostgreSQL conversion also handles bracketed arrays; MS SQL preserves brackets when converting to Stack. These are textual conversions and can also affect matching text in strings and comments.

## Known limitations

- The Tree-sitter grammar covers common Stack syntax; advanced annotations, destructuring, and anonymous functions have incomplete highlighting coverage. Diagnostics and formatting use the separate language server parser.
- Automatic server downloads are limited to Windows x64 and Linux x64.
- Native protocol tests do not replace testing inside Zed. CodeLens navigation, visible indexing progress, first-download/offline startup, and SQL conversion actions need an editor check with the exact server and extension candidate before catalog submission.

## Development

Prerequisites: Rust/Cargo with `wasm32-wasip2`, Node.js when regenerating parsers, and a C compiler for native grammar tests. npm is not used.

```sh
cargo install tree-sitter-cli --version =0.25.10 --locked --root .local/tree-sitter-cli
cargo run --locked -p stack-dev -- test
cargo run --locked -p stack-dev -- queries
cargo run --locked -p stack-dev -- xml-test
cargo run --locked -p stack-dev -- xml-queries
cargo test --locked --workspace
cargo fmt --all -- --check
cargo clippy --locked --workspace --all-targets --all-features -- -D warnings
cargo clippy --locked --target wasm32-wasip2 -- -D warnings
cargo build --locked --target wasm32-wasip2
cargo run --locked -p stack-dev -- smoke /absolute/path/to/stack-lang-server
```

Use an `.exe` path for the smoke test on Windows. The smoke checks initialization progress, hover, completion response shape, symbols, semantic tokens, formatting, diagnostics, and shutdown using isolated workspaces. An empty completion list is accepted. Logs are written to `.local/lsp-smoke`; this is a native protocol test, not a Zed UI test.

The development tool requires Tree-sitter CLI 0.25.10, preferring `.local/tree-sitter-cli/bin` over PATH. Generated C and headers are committed. Regenerate the Stack parser with `cargo run --locked -p stack-dev -- generate` (ABI 14); XML regeneration is described in [tree-sitter/xml/README.md](tree-sitter/xml/README.md). Default workspace builds target the extension; use `-p stack-dev` for native tooling.

To test edited grammars before publishing them, run this from the repository root in PowerShell:

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\prepare-dev.ps1
```

The script stages the extension in `.local/dev-extension` with local Git snapshots of both grammars. Install that directory with **zed: install dev extension**. Rerun the script after editing extension sources, queries, snippets, configuration, or generated parsers, then use **Rebuild** in Zed. The tracked public manifest stays unchanged. Installing the repository root instead uses the public grammar revisions, even if local grammar sources have changed.

## Release preparation

Keep the extension version in `extension.toml`, `Cargo.toml`, and `Cargo.lock` in sync. Move `Unreleased` changelog entries under the release version when releasing. For server updates, change the tag, both assets, and their SHA-256 hashes together in `server-release.json`.

After grammar changes, push their generated sources and pin both grammar entries in `extension.toml` to a reachable HTTPS commit containing those sources. The vendored XML grammar includes local Unicode fixes and must use this repository's copy.

Before submission, check hosted CI and manually test the exact candidate in Zed, including startup without a configured server, cached offline startup, navigation, completion, formatting, resources, SQL, and snippets. Follow the [Zed publishing guide](https://zed.dev/docs/extensions/publishing/overview) to register `stack-lang` in the extensions repository. Catalog submission is a separate step.

## License

[MIT](LICENSE). The vendored XML grammar retains its [upstream MIT license](tree-sitter/xml/LICENSE) and [provenance](tree-sitter/xml/README.md).
