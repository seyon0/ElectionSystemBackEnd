program rotationalswap;
var
  ary:array[1..10]of integer;
  i, n,j, temp:integer;
begin
  writeln('enter the index of array');
  readln(n);
  for i:=1 to n do

    writeln('enter the elements');
    readln(ary[i]);

  for i:= 1 to n do
  write(ary[i],' ');
  writeln;
  readln;
  for j:= 1 to n do

    temp:= ary[n];
    for i:=n downto 2 do

    ary[i]:= ary[i-1];

    ary[1]:=temp;
    for i:=1 to n do
    write(ary[i],' ');
    writeln;


  readln;
end.

