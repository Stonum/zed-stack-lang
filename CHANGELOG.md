# Changelog

## Unreleased

- Add a catalog manifest with public, pinned Stack and XML grammar revisions and an MIT license for the extension.
- Stage local development builds separately so preparing local grammars preserves the public manifest.
- Pin automatic language server downloads to [v0.8.5](https://github.com/Stonum/stack-lang-server/releases/tag/v0.8.5), with verified SHA-256 hashes for Windows x64 and Linux x64. The server includes closed-file index updates, compatible CodeLens navigation, standard indexing progress, and SQL conversion code actions.
- Add bilingual Stack syntax highlighting, bracket matching, indentation, and outline for `.prg`, `.hdl`, and `.rpt` files.
- Highlight report names and Form Feed markers with strong emphasis and section names with the label style.
- Detect Stack shebangs and report headers; provide example filename associations for `.rpt_*`, `.pa`, and `.pa_*` reports.
- Highlight tagged templates, nested `${…}` expressions, method calls, and embedded SQL, including Stack table references and query parameters.
- Add Stack Resource and Stack Dictionary support with Unicode XML names.
- Use the shared Stack LSP session for standalone SQL when Zed's SQL extension is installed.
- Add 19 Stack snippets with Russian prefixes and English descriptions.
- Connect language server features including completion, hover, navigation, diagnostics, formatting, and CodeLens. Support configured binaries, PATH discovery, and verified automatic downloads.
- Add Rust, Tree-sitter, query, and native LSP smoke checks. The smoke waits for standard initialization progress.
- Run CI checks and the pinned language server smoke on Windows and Linux.
- Document configuration, platform limits, and SQL conversion actions available with server v0.8.5; remove the development roadmap.
