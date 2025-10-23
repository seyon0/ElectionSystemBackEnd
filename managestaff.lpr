program managestaff;
var
  staffid:array[1..2] of string;
  stafffname:array[1..2] of string;
  stafflname:array[1..2] of string;
  staffage:array[1..2] of integer;
  staffgender:array[1..2] of string;
  i:integer;
begin
  for i:=1 to 2 do
  begin
  writeln('enter the staff Details');
  writeln('enter the Staff ID');
  readln(staffid[i]);
  writeln('enter the first name');
  readln(stafffname[i]);
  writeln('enter the last name');
  readln(stafflname[i]);
  writeln('enter the staff age');
  readln(staffage[i]);
  writeln('enter the staff gender');
  readln(staffgender[i]);
  end;
  for i:=1 to 2 do
  begin
  writeln(staffid[i],',',stafffname[i],',',stafflname[i],',',staffage[i],',',staffgender[i])


  end;
  writeln;
  readln;

end.

