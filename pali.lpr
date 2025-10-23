program pali;
var
  input, reinput:string;
  i:integer;
begin
  writeln('enter the word');
  readln(input);
  reinput:='';
  for i:=length(input) downto 1 do
  reinput:=reinput+input[i];
  if (input = reinput) then
  writeln('the word is pallindrom')
  else
  writeln('the the word is not pallindrom');
  readln;

end.

