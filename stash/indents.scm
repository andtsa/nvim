
; Indent inside any block node 
(block) @indent.begin

; Indent inside match braces
(match_expression) @indent.begin

; Indent inside parameter lists (start on '(' only)
(parameters) @indent.begin
("(") @indent.begin
(")") @indent.end

; Align closing brace
("}") @indent.end

