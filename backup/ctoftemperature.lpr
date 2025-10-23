program ctoftemperature;
var
  celcius, farenheat:real;
begin
  writeln('enter the celcius value');
  readln(celcius);
  farenheat:= (celcius*9/5)+32;
  writeln('the value of farenheat is ',farenheat);
  readln;

end.

