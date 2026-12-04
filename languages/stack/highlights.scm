(comment) @comment
(identifier) @variable
; Keep report markers prominent and distinct from ordinary properties.
; The anonymous first child is the Form Feed token (one or two characters).
(report_header
  _ @emphasis.strong
  name: (report_name) @emphasis.strong)
(report_section
  _ @emphasis.strong
  name: (report_name) @label)
(number) @number
(string) @string
(template_string) @string
; SQL vocabulary from the VS Code Stack grammar, matched against whole words.
((sql_word) @keyword
 (#match? @keyword "(?i)^(as|on|constraint|database|index|trigger|view|table|use|go|into|exec|execute|openquery|values|where|group|having|set|insert|select|delete|update|truncate|create|from|with|declare|union|all|inner|left|right|join|outer|cross|apply|pivot|unpivot|order|over|by|in|ties|fetch|next|rows|last|first|nulls|null|is|partition|lateral|true|false)$"))
((sql_word) @keyword
 (#match? @keyword "(?i)^(if|case|then|when|else|end|begin|like|or|and|between|not|exists|top|distinct|limit|desc|asc|concatenate|convert|lower|substring|translate|trim|upper)$"))
((sql_word) @keyword
 (#match? @keyword "(?i)^(smallint|integer|bigint|decimal|numeric|real|smallserial|serial|bigserial|money|varchar|character|char|text|bytea|timestamp|date|time|interval|boolean|enum|point|line|lseg|box|path|polygon|circle|cidr|inet|macaddr|macaddr8|tsvector|tsquery|uuid|xml|json|jsonb|jsonpath|array|composite|int4range|int8range|numrange|tsrange|tstzrange|daterange|oid|regproc|regprocedure|regoper|regoperator|regclass|regtype|regrole|regnamespace|regconfig|regdictionary|any|anyelement|anyarray|anynonarray|anyenum|anyrange|cstring|internal|language_handler|fdw_handler|record|void|opaque)$"))
(sql_number) @number
(sql_comment) @comment
(sql_stack_reference) @keyword
(sql_parameter) @variable.parameter
(boolean) @boolean
(null) @constant
(function_declaration name: (qualified_name) @function)
(method_declaration name: (identifier) @function.method)
(class_declaration name: (identifier) @type)
(call_expression function: (identifier) @function)
(member_expression property: (identifier) @property)
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
[";" "," "."] @punctuation.delimiter
(pair ":" @punctuation.delimiter)
(switch_clause ":" @punctuation.delimiter)

(keyword) @keyword
[(date) (time)] @number

[
  "+" "-" "*" "/" "%"
  "=" "+=" "-=" "*=" "/=" "%="
  "==" "!=" "<" ">" "<=" ">="
  "&&" "||" "!" "&" "|"
  "++" "--" "?" "..."
] @operator

(conditional_expression ":" @operator)
(binary_expression operator: (keyword) @operator)
(unary_expression (keyword) @operator)

(template_tag) @keyword
(template_text) @string
(escape_sequence) @string.escape
(template_string ["\"" "`"] @string)
(template_substitution) @embedded
(template_substitution ["${" "}"] @punctuation.special)
(call_expression function: (member_expression property: (identifier) @function.method))
