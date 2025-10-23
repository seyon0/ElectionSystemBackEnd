program rotationalswap;
var
  ary:array[1..10]of integer;
  i, n,j, temp:integer;
begin
  writeln('enter the index of array');
  readln(n);
  for i:=1 to n do
  begin
    writeln('enter the elements');
    readln(ary[i]);
  end;
  for i:= 1 to n do
  write(ary[i],' ');
  writeln;
  readln;
  for j:= 1 to n do
  begin
    temp:= ary[n];
    for i:=n downto 2 do
    begin
    ary[i]:= ary[i-1];
    end;
    ary[1]:=temp;
    for i:=1 to n do
    write(ary[i],' ');
    writeln;

  end;
  readln;
end.

