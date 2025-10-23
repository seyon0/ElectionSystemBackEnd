program alphabet;

var
  i:char;
  count,j,pos:integer;
  input,word:string;
begin
  write('Type the Paragraph: ');
  readln(input);
  for i:= 'a' to 'z' do
  begin
    count:=0;
    for j:=1 to length(word) do
    if i=word[j] then
    count:=count+1;
    writeln(i,' = ',count);
  end;
  for i:= 'a' to 'z' do
  begin
  write(i,' : ');
  begin
    for j:=1 to length(word) do
    if word[j]=i then
    begin
    pos:= j;
    write(' ',pos);

    end;
    writeln;
  end;
  end;
  readln;
end.
