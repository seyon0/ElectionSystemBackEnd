program maxmin;
var
  i, max, min, num: integer;
begin
  max:=0;
  min:=100000;
  for i:= 1 to 4 do
  begin
    writeln('enter the numbers=');
    readln(num);
    if (num>max) then
    max:=num;
    if (num<min) then
    min:=num
  end;
  writeln('the maximnum number is ', max);
  writeln('the minimum number is ', min);
  readln;

end.

