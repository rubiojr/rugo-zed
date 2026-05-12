use zed_extension_api as zed;

// The Rugo extension is data-only: it ships a tree-sitter grammar, language
// configuration, queries, and snippets. There is no language server and no
// debug adapter, so every default `Extension` trait method is acceptable
// as-is and we only need `new()`.

struct RugoExtension;

impl zed::Extension for RugoExtension {
    fn new() -> Self {
        Self
    }
}

zed::register_extension!(RugoExtension);
