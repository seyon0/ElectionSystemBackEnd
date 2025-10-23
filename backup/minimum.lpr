program minimum;
var
  min:integer;
  num:integer;
  i:integer;
begin
  for i:=1 to 4 do
  begin
    writeln('Enter Your Number');
    readln(num);
    if (num<min) then
    min:=num;
  end;
  writeln('min is');
  readln(min);
end.

