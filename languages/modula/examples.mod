MODULE HelloWorld;
FROM InOut IMPORT Write, WriteLn, WriteString;
BEGIN
  WriteString('Hello, World!');
  WriteLn;
END HelloWorld.

DEFINITION MODULE Stack;
  TYPE 
    Stack;
  PROCEDURE Push(s: Stack; x: INTEGER);
  PROCEDURE Pop(s: Stack): INTEGER;
END Stack.

IMPLEMENTATION MODULE Stack;
  TYPE
    Stack = ARRAY [1..100] OF INTEGER;
  VAR
    top: INTEGER;
  
  PROCEDURE Push(s: Stack; x: INTEGER);
  BEGIN
    IF top < 100 THEN
      s[top] := x;
      INC(top);
    END;
  END Push;
END Stack.