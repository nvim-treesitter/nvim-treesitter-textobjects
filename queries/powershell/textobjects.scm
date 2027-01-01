; function
[
  (function_statement)
  (class_method_definition)
] @function.outer

[
  (function_statement
    (script_block) @function.inner)
  (class_method_definition
    (script_block) @function.inner)
]

; class
[
  (class_statement)
  (enum_statement)
] @class.outer

(class_statement
  "{"
  _+ @class.inner
  "}")

(enum_statement
  "{"
  _+ @class.inner
  "}")

; parameter
[
  (script_parameter)
  (class_method_parameter)
] @parameter.inner

(parameter_list
  (script_parameter) @parameter.outer
  .
  "," @parameter.outer)

(parameter_list
  "," @parameter.outer
  .
  (script_parameter) @parameter.outer .)

(parameter_list
  .
  (script_parameter) @parameter.outer .)

(class_method_parameter_list
  (class_method_parameter) @parameter.outer
  .
  "," @parameter.outer)

(class_method_parameter_list
  "," @parameter.outer
  .
  (class_method_parameter) @parameter.outer .)

(class_method_parameter_list
  .
  (class_method_parameter) @parameter.outer .)

; loop
[
  (foreach_statement)
  (for_statement)
  (while_statement)
  (do_statement)
] @loop.outer

[
  (foreach_statement
    (statement_block
      (statement_list) @loop.inner))
  (for_statement
    (statement_block
      (statement_list) @loop.inner))
  (while_statement
    (statement_block
      (statement_list) @loop.inner))
  (do_statement
    (statement_block
      (statement_list) @loop.inner))
]

; conditional
[
  (if_statement)
  (elseif_clause)
  (else_clause)
  (switch_statement)
  (switch_clause)
] @conditional.outer

[
  (if_statement
    (statement_block
      (statement_list) @conditional.inner))
  (elseif_clause
    (statement_block
      (statement_list) @conditional.inner))
  (else_clause
    (statement_block
      (statement_list) @conditional.inner))
  (switch_statement
    (switch_body
      (switch_clauses) @conditional.inner))
  (switch_clause
    (statement_block
      (statement_list) @conditional.inner))
]

; block
[
  (script_block_expression)
  (named_block)
  (try_statement)
  (catch_clause)
  (finally_clause)
  (trap_statement)
  (data_statement)
] @block.outer

(script_block_expression
  "{"
  _+ @block.inner
  "}")

[
  (named_block
    (statement_block
      (statement_list) @block.inner))
  (try_statement
    (statement_block
      (statement_list) @block.inner))
  (catch_clause
    (statement_block
      (statement_list) @block.inner))
  (finally_clause
    (statement_block
      (statement_list) @block.inner))
  (trap_statement
    (statement_block
      (statement_list) @block.inner))
  (data_statement
    (statement_block
      (statement_list) @block.inner))
]

; comment
(comment) @comment.outer
