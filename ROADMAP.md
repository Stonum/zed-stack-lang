# Stack for Zed — roadmap

Updated December 4, 2026. Local development is supported; catalog submission remains on hold pending editor acceptance and distribution preparation.

## Local extension work

- **Implemented:** bilingual Stack grammar, highlighting, brackets, indentation and outline; tagged templates and embedded SQL; report headings and filename/first-line detection; RX/XDIC with Unicode XML names; standalone SQL through the shared LSP session (requires Zed's SQL extension).
- **Snippets implemented:** 19 Stack snippets passed the pinned Zed snippet parser. Representative Function, Switch and Execute query insertion and cursor stops were tested in Zed 1.29.2; insertion of all 19 has not been tested in the editor.
- A versioned fallback follows configured binary paths and PATH. The downloader and Windows CI share [server-release.json](server-release.json), now pinned to [v0.8.4](https://github.com/Stonum/stack-lang-server/releases/tag/v0.8.4). Both Windows x64 and Linux x64 assets were downloaded and their SHA-256 hashes checked against GitHub release metadata. Editor acceptance of this release remains pending.
- On Windows, a clean checkout previously built the WASM extension, passed Rust and Tree-sitter checks, prepared the dev extension and passed stdio smoke. On December 4, Rust tests, formatting, native/WASM Clippy and WASM build passed again. The updated smoke passed against the downloaded v0.8.4 Windows release, including initialization progress begin/end, hover, symbols, semantic tokens, formatting, diagnostics and shutdown. Its completion response remained empty.
- Editor acceptance remains open for a first download and an offline restart in Zed, the Linux x64 runtime, and a concrete completion result. The stdio fixture received a valid but empty completion response. Repeat the grammar, snippets, resource and SQL checks with the server candidate before catalog submission.
- The Windows CI workflow runs build, lint, tests and dev extension preparation. Confirm a successful hosted run for the submission commit.
- Advanced annotations, destructuring and anonymous functions still need further grammar coverage.

## Common language server

Implement server changes in `stack-lang-server`. Keep extension-specific changes in this repository.

- **Closed-file index — implemented in v0.8.4.** The server registers watched files. Previous local Windows tests verified that Zed and VS Code update closed HDL symbols and RX references after external changes, including in directories listed in `stack.ini`. The VS Code client uses the server subscription. Repeat acceptance with the pinned release before publishing. See local `docs/stage6a.md` for the original reproduction.
- **Workspace roots.** The server uses the roots available at startup. In the Windows test, Zed started separate server sessions for Stack files in two worktrees. A shared `stack.ini` let one session index both source roots. VS Code supplied both folders at startup. Replacing the second folder took effect on a fresh server launch. The server advertises support for initial workspace folders and does not subscribe to folder change notifications.
- **CodeLens — implemented in v0.8.4, editor acceptance pending.** The server sends `editor.action.goToLocations` for both editors. This extension enables server lenses by default; Zed's `code_lens` setting controls requests and display. Verify navigation and startup refresh with the pinned release.
- **Indexing progress — implemented in v0.8.4, editor acceptance pending.** The server uses standard `window/workDoneProgress/create` and `$/progress` begin/report/end when the client advertises support. Server integration tests cover the protocol; visible progress and cleanup in Zed still need a live check.
- **SQL transformations — implemented in the common server, editor acceptance pending.** Zed uses range-based code actions with versioned workspace edits; VS Code commands call the same implementation with all selections. A current local server build is required; the pinned v0.8.4 release does not include these actions. Check selection/whole-document conversion and Undo in Zed before release.

## Deferred catalog work

After acceptance of the pinned release, use a public HTTPS revision for the Stack grammar, add the extension license at the root, confirm the catalog ID and hosted CI, and manually test the exact submission commit. Keep the release manifest and changelog in sync with any further server update. Submit to the catalog in a separate step.
