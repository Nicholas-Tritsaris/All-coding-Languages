program HelloWorld;
uses
  SysUtils;
begin
  WriteLn('Hello, World!');
end.

// Procedures
procedure PrintMessage(msg: string);
begin
  WriteLn(msg);
end;

// Functions
function Add(a, b: Integer): Integer;
begin
  Result := a + b;
end;

// Classes
type
  TPerson = class
  private
    FName: string;
    FAge: Integer;
  public
    constructor Create(AName: string; AAge: Integer);
    procedure Display;
  end;

// Loop
var
  i: Integer;
begin
  for i := 1 to 10 do
    WriteLn(i);
end;