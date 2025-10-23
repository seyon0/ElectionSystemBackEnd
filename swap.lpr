program swap;
var
ary: array[1..5] of integer;
n,i,temp :integer;
begin
  writeln('enter the value of array');
  readln(n);
  for i:= 1 to n do
  begin
    writeln('enter the elements');
    readln(ary[i]);
    end;
  for i:=1 to n do
  begin
  temp:= ary[1];
  ary[1]:=ary[n];
  ary[n]:=temp;

  end;
  for i:=1 to n do
  writeln('the swaped is ',ary[i]);
  readln();


end.

