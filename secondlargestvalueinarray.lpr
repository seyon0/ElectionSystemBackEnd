program secondlargestvalueinarray;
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

  writeln('The Second Largest:');
  writeln(arr[n-1]);
  readln;
  end.
