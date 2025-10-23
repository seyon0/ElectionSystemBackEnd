program pallindrom;
var
  word:array [1..10] of string;
  reword:array [1..10] of string;
  input:string;


begin
  writeln('Enter the word');
  readln(word[input]);
  for input:= 10 downto 1 do
  writeln('the pallindrom match');
  readln(reword[input]);
  if (word[input]=reword[input]) then
  writeln('the word is pallindrom')
  else
    writeln('the word is not a pallindrom');
  readln();
end.

