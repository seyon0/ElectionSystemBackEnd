program maxnum;
var
      num:integer;
      max:integer;
      i:integer;
begin
       max:=0;
       for i:= 1 to 3 Do
       begin
         writeln('Enter the Number');
         readln(num);
         if (num>max)then
         max:=num
       end;
       writeln('The Maximum Number is=',max);
       readln;


end.

