program copyarray;
var
  A:array [1..50] of integer;
  B:array [1..50] of integer;
  num, i :integer;
begin
  writeln('enter the value of array');
  readln(num);

  for i:= 1 to num do
  begin
    writeln('emter the elements');
    readln(A[i]);
  end;

  for i:=1 to num do
  begin
  B[i]:=A[i];
  write(B[i],', ');
  end;

  readln;

end.

