program averageuserinput;
var
  num:integer;
  sum:integer;
  ave:double;
  i:integer;

begin
    sum:=0;
    for i:=1 to 10 do
    begin
      writeln('input your number');
      readln(num);
      sum:=sum+num

    end;
       ave:=sum div 10.0;
       writeln(ave:0:2);
       readln;



end.

