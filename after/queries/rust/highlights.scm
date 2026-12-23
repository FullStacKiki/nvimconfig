;; extends
; nomi importati da soli (use a::{b, c};): moduli o funzioni, non variabili
(use_list (identifier) @module (#lua-match? @module "^%l"))
(use_list (scoped_identifier name: (identifier) @module (#lua-match? @module "^%l")))
(use_declaration argument: (scoped_identifier name: (identifier) @module (#lua-match? @module "^%l")))
; varianti dove l'enum viene definito
(enum_variant name: (identifier) @constructor.variant)
(attribute_item (attribute (identifier) @attribute))
(inner_attribute_item (attribute (identifier) @attribute))
