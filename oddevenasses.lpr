program oddevenasses;
var
  ary:array[1..20] of integer;
  num, i, ecount, esum, ocount, osum :integer;
begin
  writeln('enter the value of array');
  readln(num);

  for i:=1 to num do
  begin
    writeln('enter the', num,'element to store');
    readln(ary[i]);
  end;
  for i:= 1 to num do
  begin
    if (ary[i] mod 2=0) then
    begin
    ecount:=ecount+1  ;
    esum:=esum+ary[i];

    end
    else
    begin
      ocount:=ocount+1 ;
      osum:=osum+ary[i]  ;

    end;
  end;

writeln('the even numbrs are: ',ecount);
writeln('the sum of even numbers is: ',esum);
writeln('the odd numbers are: ',ocount);
writeln('the sum of odd number is: ',osum);
readln;

end.

