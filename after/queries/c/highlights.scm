;; extends
; tipi tipo uint64_t / size_t: il parser li tratta come tipi base, qui diventano "tipi con nome"
((primitive_type) @type.named
  (#lua-match? @type.named "_t$"))
; il nome nuovo in "typedef … nome;" e il nome dopo "struct"
(type_definition declarator: (primitive_type) @type.definition)
(struct_specifier name: (type_identifier) @type.struct)
