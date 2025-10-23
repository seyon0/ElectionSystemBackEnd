program arra;
var

  num, sum:integer;
  input: array [1..10] of integer;
begin
  writeln('store the value in array');
  for num:=1 to 10 do
  begin
    writeln('enter the value');
    readln(input[num]);


  end;
  for num:=1 to 10 do
  writeln('the stored value are',input[num]);
  readln;
    sum:= sum+input[num];
  writeln('the sum of the array is :',sum);
  readln;
  for num:= 10 downto 1 do
  writeln('the reversed value are', input[num]);
  readln;
end.

