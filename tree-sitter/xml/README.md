# Stack XML grammar

Vendored from tree-sitter-grammars/tree-sitter-xml at
5000ae8f22d11fbe93939b05c1e37cf21117162d (MIT, see LICENSE).

Local changes implement XML NameStartChar / NameChar in the grammar and
external scanner, independent of the C locale. Tag names retain full UTF-8
code points when matching opening and closing tags. Resource regression tests
cover Cyrillic attributes, namespaces, combining characters, supplementary
code points, entity references and mismatched Unicode names.

Regenerate from the extension root with tree-sitter CLI 0.25.10:

    cd tree-sitter/xml/xml
    ../../../.local/tree-sitter-cli/bin/tree-sitter generate --abi 14
    cd ../dtd
    ../../../.local/tree-sitter-cli/bin/tree-sitter generate --abi 14

Then run from the extension root:

    cargo run --locked -p stack-dev -- xml-test
    cargo run --locked -p stack-dev -- xml-queries
    ./scripts/prepare-dev.ps1

Rebuild the dev extension in Zed after updating the grammar snapshot.
The DTD grammar and upstream corpus are retained to check shared grammar rules.
