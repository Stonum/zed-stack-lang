# Changelog

## Unreleased

- Pin the downloaded language server to [v0.8.4](https://github.com/Stonum/stack-lang-server/releases/tag/v0.8.4), with verified Windows x64 and Linux x64 hashes. This includes closed-file index updates, startup workspace roots, compatible CodeLens navigation and standard indexing progress. Editor acceptance of this release remains pending; see the [roadmap](ROADMAP.md).
- Update the native LSP smoke test to wait for standard initialization progress instead of the removed custom status notification.

- Highlight report names with strong emphasis and section names with the label style; give Form Feed markers their own strong emphasis, distinct from ordinary properties.
- Recognize Stack shebangs and report headers so reports with custom extensions also receive highlighting and language server features.
- Add filename associations for `.rpt_*`, `.pa` and `.pa_*` reports to the example Zed settings, independent of their first line.

- Restore embedded SQL highlighting in tagged template strings while preserving substitutions in SQL references and comments.

- Fix resource and dictionary highlighting for Cyrillic and other Unicode XML names.

The first Stack lang extension for Zed is in development.

- Added syntax highlighting, bracket matching, indentation, and outline support for Stack `.prg`, `.hdl`, and `.rpt` files.
- Added tagged template highlighting with separate `${…}` expressions, nested templates and method calls.
- Added embedded SQL highlighting in double-quoted and backtick Stack strings, including Stack table references and query parameters.
- Added language support for Stack resources and dictionaries. The same Stack LSP session also handles standalone SQL files by default.
- Added 19 Stack snippets for common constructs and queries.
- Connected Stack language server features such as hover, navigation, diagnostics, and formatting. The development build can use a local server or download a verified binary. See the [server release manifest](server-release.json) for the version used by the downloader.
