program twodiminsionalarray;
var
  ary:array [1..10, 1..10] of integer;
  i, num : integer;
begin
  writeln('enter the value of array');
  readln(num);

  for i:= 1 to num do
  begin
  writeln('enter the elements');
  readln(ary[i][1]);

  end;
  for i:= 1 to num do
  begin
  ary[i][2]:=ary[i][1];
  write('the copied array is', ary[i][2]);
  read;

  end;


end.

