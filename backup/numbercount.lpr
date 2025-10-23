program numbercount;
var
  number: array [1..50] of integer;
  n, i, j, count: integer;
  visited: array [1..50] of boolean;
begin
  writeln('enter the value of array');
  readln(n);

  if n <= 50 then
    writeln('array created successfully')
  else
  begin
    writeln('Sorry! invalid array, you can create array within 1 to 50');
    readln;
    exit;
  end;

  for i := 1 to n do
  begin
    writeln('enter the elements');
    readln(number[i]);
    visited[i] := false;   { mark all as not yet counted }
  end;

  writeln('Array elements are: ');
  for i := 1 to n do
    write(number[i], ',');
  writeln;

  { counting logic }
  for i := 1 to n do
  begin
    if not visited[i] then
    begin
      count := 1;
      for j := i + 1 to n do
      begin
        if number[i] = number[j] then
        begin
          count := count + 1;
          visited[j] := true;   { mark as already counted }
        end;
      end;
      writeln(number[i], ' occurs ', count, ' times');
    end;
  end;

  readln;
end.

