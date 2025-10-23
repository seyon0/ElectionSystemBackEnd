program swap2;
var
  arr:array [1..50]of integer;
  n,i,j,temp :integer;
begin
  writeln('enter the value of array');
  readln(n);
  for i:= 1 to n do
  begin
  writeln('enter the elements');
  readln(arr[i]);
  end;
  for i:=1 to n do
  write(arr[i],' ');
  readln;

  for j:=1 to n do
  begin
  temp:=arr[n];

  for i:=n downto 2 do
  begin
  arr[i]:=arr[i-1];
  end;
  arr[1]:=temp;
  for i:=1 to n do

  write(arr[i],' ');
  readln;


  end;

end.

