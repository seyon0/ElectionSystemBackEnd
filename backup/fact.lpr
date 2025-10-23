program factorial;
var
  num:integer;
  i:integer;
  fact:integer;


begin

   writeln('Enter the Number');
   readln(num);
   fact:=num;
   for i:= num-1 downto 1 do
   begin
   fact:= fact*i;

   end;
   writeln(fact);
   readln;
end.

