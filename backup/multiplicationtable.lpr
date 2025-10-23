program multiplicationtable;
var
  input, mul:integer;
  i:integer;
begin
  writeln('Enter the Number');
  readln(input);
  i:= 1;
  for i:=i+1 to 10 do
  begin
  mul:= i*input;

  end;
  writeln('the multiplication table is',mul );
  readln;

end.

