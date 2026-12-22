(comment) @comment.outer

; statements and comments are direct children of a block
(function_definition) @function.outer

(function_definition
  ([
    body: (_)
    (comment)
  ] @function.inner
    "|"?)+)

(parameters
  [
    (identifier)
    (default_parameter)
    (spread)
  ] @parameter.inner)

(parameters
  "," @parameter.outer
  .
  [
    (identifier)
    (default_parameter)
    (spread)
  ] @parameter.outer)

(parameters
  .
  [
    (identifier)
    (default_parameter)
    (spread)
  ] @parameter.outer
  .
  "," @parameter.outer)

(if_statement) @conditional.outer

(if_statement
  ([
    body: (_)
    (comment)
  ] @conditional.inner
    "|"?)+)

[
  (for_loop)
  (while_loop)
] @loop.outer

(for_loop
  ([
    body: (_)
    (comment)
  ] @loop.inner
    "|"?)+)

(while_loop
  ([
    body: (_)
    (comment)
  ] @loop.inner
    "|"?)+)

[
  (call_expression)
  (method_expression)
] @call.outer

(command
  name: (command_name) @_name
  .
  (_)? @return.inner
  (#any-of? @_name "retu" "retur" "return")) @return.outer

(function_definition
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(if_statement
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(elseif_clause
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(else_clause
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(for_loop
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(while_loop
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(try_statement
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(catch_clause
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(finally_clause
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(augroup_statement
  ([
    body: (_)
    (comment)
  ] @block.inner
    "|"?)+) @block.outer

(_
  body: (_) @statement.outer)

((syntax_statement
  (pattern) @regex.inner @regex.outer)
  (#offset! @regex.outer 0 -1 0 1))

[
  (integer_literal)
  (float_literal)
] @number.inner

(let_statement
  left: (_) @assignment.lhs
  [
    right: (_)
    (heredoc)
  ] @assignment.rhs @assignment.inner) @assignment.outer

(let_statement
  left: (_) @assignment.inner)
