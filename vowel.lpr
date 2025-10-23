program vowel;
var
  i, vowels, consonents:integer;
  word:string;

begin
  writeln('Enter the Word');
  readln(word);

  for i:=1 to length(word) do
  begin
  if ((word[i]='a')or(word[i]='e')or(word[i]='i')or(word[i]='o')or(word[i]='u')) then
  vowels:=vowels+1
  else
  consonents:=consonents+1 ;
  end;
  writeln('the number of vowels is ',vowels);
  writeln('the number of consonents is ',consonents);
  readln;
end.

