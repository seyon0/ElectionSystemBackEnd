program electionsystem;
var
  parties:array [1..50] of string;
  vote:array [1..50] of integer;
  num_qualified, num_disqualified: integer;
  qualified_parties: array [1..50] of string;
  qualified_vote: array [1..50]of integer;
  disqualified_parties: array[1..50] of string;
  disqualified_vote: array[1..50] of integer;
  getvote:array [1..50] of integer;

  electiondistrict, diqlist, qlist, heighestparti:string;
  allocatedseat, registeredparties, getname, validvotes, voteparties, get, gv,i, j, diqvote, newvalidvote, heighestvote, discount, qlicount:integer;
  disqualifingvote:real;

begin
  writeln('Welcome to the Sri Lanka General Election System');
  writeln('Enter the Name of the District');
  readln(electiondistrict);
  writeln('Enter the Number of Seats Allocated for ',electiondistrict,' District');
  readln(allocatedseat);
  writeln('Enter the Number of Registered Parties in ',electiondistrict,' District');
  readln(registeredparties);

  for i:= 1 to registeredparties do
  begin
    writeln('Enter the Name of the Registered Paty');
    readln(parties[i]);
  end;

  writeln('Enert the Number of valid Votes:');
  readln(validvotes);

  disqualifingvote:= (validvotes*5)/100;
  writeln('disqualifing vote are = ',disqualifingvote:2:1);

  for i:= 1 to registeredparties do
  begin
    writeln('the ',parties[i],' vote :');
    readln(getvote[i]);
    if getvote[i] < disqualifingvote then
    begin
    discount:= discount+1;
    disqualified_vote[discount]:= getvote[i];
    disqualified_parties[discount]:=parties[i];
    diqvote:= diqvote+ disqualified_vote[discount];
    end
    else
    begin
    qlicount:=qlicount+1;
    qualified_vote[qlicount]:=getvote[i];
    qualified_parties[qlicount]:=parties[i];

    end
  end;

  newvalidvote := validvotes - diqvote;
  writeln('Total Valid Votes After Dis Qualification= ',newvalidvote);
  readln;

  for i:= 1 to qlicount do
    if  (qualified_vote[i] > heighestvote) then
    begin
    heighestvote:=qualified_vote[i];
    heighestparti:=qualified_parties[i];
    end;

  newallocatedseat:=allocatedseat-1;

  votrequiredperseat:=newvalidvote div newallocatedseat;

  for i:= 1 to qlicount do
  begin
   fseatallo[i]:= (qualified_vote[i]) div voterequiredperseat;
   sseatallo[i] := (qualified_vote[i]) mod voterequiresdperseat;
   fsum := fsum+fseatallo[i];
   srname[i]:= quailfied_parties[i];
  end;

  writeln('the heighest vote is = ',heighestvote);
   writeln('the heighest vote parti  is = ',heighestparti);
  readln;











end.

