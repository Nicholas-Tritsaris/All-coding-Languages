program HelloWorld;
uses
  Crt;
begin
  WriteLn('Hello, World!');
end.

{ Procedures }
procedure Greet(name: string);
begin
  WriteLn('Hello, ' + name);
end;

{ Functions }
function Add(a, b: integer): integer;
begin
  Add := a + b;
end;

{ Arrays }
var
  numbers: array[1..10] of integer;
  i: integer;
begin
  for i := 1 to 10 do
    numbers[i] := i * 2;
end;

{ Records }
type
  Person = record
    name: string;
    age: integer;
  end;