program electionsystem;
var
  parties: array [1..50] of string;
  vote: array [1..50] of integer;
  num_qualified, num_disqualified: integer;
  qualified_parties: array [1..50] of string;
  qualified_vote: array [1..50] of integer;
  disqualified_parties: array [1..50] of string;
  disqualified_vote: array [1..50] of integer;
  getvote: array [1..50] of integer;

  electiondistrict, heighestparti, tempname: string;
  allocatedseat, registeredparties, validvotes, diqvote, newvalidvote,
  heighestvote, discount, qlicount, newallocatedseat, voterequiredperseat,
  fsum, remseat, tempvote, i, j: integer;

  disqualifingvote: real;

  fseatallo, sseatallo, secseat: array [1..50] of integer;
  srname: array [1..50] of string;

begin
  writeln('Welcome to the Sri Lanka General Election System');
  writeln;
  write('Enter the Name of the District: ');
  readln(electiondistrict);
  writeln;
  write('Enter the Number of Seats Allocated for ', electiondistrict, ' District: ');
  readln(allocatedseat);
  writeln;
  write('Enter the Number of Registered Parties in ', electiondistrict, ' District: ');
  readln(registeredparties);
  writeln;

  for i := 1 to registeredparties do
  begin
    write('Enter the Name of the Registered Party: ');
    readln(parties[i]);
  end;

  writeln;
  write('Enter the Number of Valid Votes: ');
  readln(validvotes);
  writeln;

  disqualifingvote := (validvotes * 5) div 100;
  writeln('Disqualifying vote threshold = ', disqualifingvote:0:1);
  writeln;

  { input votes and classify parties }
  for i := 1 to registeredparties do
  begin
    write('Enter the votes received by ', parties[i], ': ');
    readln(getvote[i]);
    if getvote[i] < disqualifingvote then
    begin
      discount := discount + 1;
      disqualified_vote[discount] := getvote[i];
      disqualified_parties[discount] := parties[i];
      diqvote := diqvote + disqualified_vote[discount];
    end
    else
    begin
      qlicount := qlicount + 1;
      qualified_vote[qlicount] := getvote[i];
      qualified_parties[qlicount] := parties[i];
    end;
  end;

  newvalidvote := validvotes - diqvote;
  writeln;
  writeln('Total Valid Votes After Disqualification = ', newvalidvote);
  writeln;

  { find highest vote party (bonus seat) }
  for i := 1 to qlicount do
  begin
    if qualified_vote[i] > heighestvote then
    begin
      heighestvote := qualified_vote[i];
      heighestparti := qualified_parties[i];
    end;
  end;

  newallocatedseat := allocatedseat - 1;
  voterequiredperseat := newvalidvote div newallocatedseat;

  { first round allocation }
  for i := 1 to qlicount do
  begin
    fseatallo[i] := qualified_vote[i] div voterequiredperseat;
    sseatallo[i] := qualified_vote[i] mod voterequiredperseat;
    fsum := fsum + fseatallo[i];
    srname[i] := qualified_parties[i];
  end;


  remseat := allocatedseat - (fsum + 1);

  writeln;

  writeln('District: ', electiondistrict);

  writeln('Total valid votes: ', validvotes);
  writeln('Disqualifying vote threshold: ', disqualifingvote:0:1);
  writeln('Disqualified parties: ');
  for i := 1 to discount do
    writeln(disqualified_parties[i], ' (', disqualified_vote[i], ')');

  writeln('Qualified parties: ');
  for i := 1 to qlicount do
    writeln(qualified_parties[i], ' (', qualified_vote[i], ')');

  writeln('Highest vote party (bonus seat): ', heighestparti, ' with ', heighestvote, ' votes');
  writeln('Votes required per seat: ', voterequiredperseat);
  writeln;
  writeln('First round seat allocation:');
  for i := 1 to qlicount do
    writeln(qualified_parties[i], ' : ', fseatallo[i]);
  writeln('Remaining seats after first round: ', remseat);
  writeln;

  writeln('Remaining votes after first round:');
  for i := 1 to qlicount do
    writeln(qualified_parties[i], ' : ', sseatallo[i]);
  writeln;

  { second round allocation based on remainders }
  if remseat > 0 then
  begin
    { sort remainders in descending order }
    for i := 1 to qlicount - 1 do
      for j := 1 to qlicount - i do
        if sseatallo[j] < sseatallo[j + 1] then
        begin
          tempvote := sseatallo[j];
          sseatallo[j] := sseatallo[j + 1];
          sseatallo[j + 1] := tempvote;

          tempname := srname[j];
          srname[j] := srname[j + 1];
          srname[j + 1] := tempname;
        end;

    { assign remaining seats to top remainders }
    for i := 1 to remseat do
      secseat[i] := secseat[i] + 1;

    writeln('Second round seat allocation:');
    for i := 1 to qlicount do
      writeln(srname[i], ' : ', secseat[i]);
    writeln;
  end;

  { final seat total }
  for i := 1 to qlicount do
  begin
    for j := 1 to qlicount do
      if qualified_parties[i] = srname[j] then
        fseatallo[i] := fseatallo[i] + secseat[j];
  end;

    { bonus seat for highest vote party }
  for i := 1 to qlicount do
  begin
    if qualified_parties[i] = heighestparti then
      fseatallo[i] := fseatallo[i] + 1;
  end;


  writeln('Final Seat Allocation');

  for i := 1 to qlicount do
    writeln(qualified_parties[i], ' : ', fseatallo[i]);


  readln;
end.

