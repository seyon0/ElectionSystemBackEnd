program assending;


var
  arr: array[1..10] of integer;
  i:integer;
  temp:integer;
  n:integer;
  j:integer;

begin
  writeln('Enter the array value: ');
  readln(n);

  writeln('Enter elements:');
  for i := 1 to n do
    readln(arr[i]);

  for i := 1 to n - 1 do
    for j := 1 to n - i do
      if arr[j] > arr[j + 1] then
      begin
        temp := arr[j];
        arr[j] := arr[j + 1];
        arr[j + 1] := temp;
      end;

  writeln('Array in ascending order:');
  for i := 1 to n do
  begin;
    write(arr[i],' ');
  end;
  readln;
  end.



