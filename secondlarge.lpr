program secondlarge;
var
  max, sl, i, n, num:integer ;
begin
  max:=0;
  writeln('enter the count');
  readln(n);
  for i := 1 to n do
  begin
  writeln('enter the numbers');
  readln(num);
  if (num>max) then
  begin
  sl:=max;
  max:=num;
  end
  else if (num>sl) and (num<max)then
  sl:=num;
  end;
  writeln('the second largest number is ',sl);
  readln;
end.

