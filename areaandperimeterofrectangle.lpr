program areaandperimeterofrectangle;
var
  length, wigth, area, perimeter:integer;
begin
  writeln('enter the length of the rectangle');
  readln(length);
  writeln('enter the wigth of the rectangle');
  readln(wigth);

  area:=length*wigth;
  writeln('the area of rectangle is',area);
  readln;

  perimeter:=2*(length+wigth);
  writeln('the perimeter is rectangle is',perimeter);
  readln;

end.

