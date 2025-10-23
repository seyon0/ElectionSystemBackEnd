program taskalpabet;
var
  input: string;
  a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,y,z:integer;
  acount,bcount,ccount,dcount,ecount,fcount,gcount,hcount,icount,jcount,kcount,lcount,mcount,ncount,ocount,pcount,qcount,rcount,scount,tcount,ucount,vcount,wcount,xcount,ycount,zcount:integer;

begin
  writeln('enter a paragraph which includes only 50 letters');
  readln(input);

  for a := 1 to length(input) do
  begin
    if (input[a] ='a') then
    acount:=acount+1
    else
    acount:=0 ;

  end;
  for b := 1 to length(input) do
  begin
    if (input[b] ='b') then
    bcount:=bcount+1
  end;
  for c := 1 to length(input) do
  begin
    if (input[c] ='c') then
    ccount:=ccount+1
  end;
  for d := 1 to length(input) do
  begin
    if (input[d] ='d') then
    dcount:=dcount+1
  end;
  for e := 1 to length(input) do
  begin
    if (input[e] ='e') then
    ecount:=ecount+1
  end;
  for f := 1 to length(input) do
  begin
    if (input[f] ='f') then
    fcount:=fcount+1
  end;
  for g := 1 to length(input) do
  begin
    if (input[g] ='g') then
    gcount:=gcount+1
  end;
  for h := 1 to length(input) do
  begin
    if (input[h] ='h') then
    hcount:=hcount+1
  end;
  for i := 1 to length(input) do
  begin
    if (input[i] ='i') then
    icount:=icount+1
  end;
  for j := 1 to length(input) do
  begin
    if (input[j] ='j') then
    jcount:=jcount+1
  end;
  for k := 1 to length(input) do
  begin
    if (input[k] ='k') then
    kcount:=kcount+1
  end;
  for l := 1 to length(input) do
  begin
    if (input[l] ='l') then
    lcount:=lcount+1
  end;
  for m := 1 to length(input) do
  begin
    if (input[m] ='m') then
    mcount:=mcount+1
  end;
  for n := 1 to length(input) do
  begin
    if (input[n] ='n') then
    ncount:=ncount+1
  end;
  for o := 1 to length(input) do
  begin
    if (input[o] ='o') then
    ocount:=ocount+1
  end;
  for p := 1 to length(input) do
  begin
    if (input[p] ='p') then
    pcount:=pcount+1
  end;
  for q := 1 to length(input) do
  begin
    if (input[q] ='q') then
    qcount:=qcount+1
  end;
  for r := 1 to length(input) do
  begin
    if (input[r] ='r') then
    rcount:=rcount+1
  end;
  for s := 1 to length(input) do
  begin
    if (input[s] ='s') then
    scount:=scount+1
  end;
  for t := 1 to length(input) do
  begin
    if (input[t] ='t') then
    tcount:=tcount+1
  end;
  for u := 1 to length(input) do
  begin
    if (input[u] ='u') then
    ucount:=ucount+1
  end;
  for v := 1 to length(input) do
  begin
    if (input[v] ='v') then
    vcount:=vcount+1
  end;
  for w := 1 to length(input) do
  begin
    if (input[w] ='w') then
    wcount:=wcount+1
  end;
  for x := 1 to length(input) do
  begin
    if (input[x] ='x') then
    xcount:=xcount+1
  end;
  for y := 1 to length(input) do
  begin
    if (input[y] ='y') then
    ycount:=ycount+1
  end;
  for z := 1 to length(input) do
  begin
    if (input[z] ='z') then
    zcount:=zcount+1
  end;

  writeln('A=',acount );
  writeln('B=',bcount );
  writeln('C=',ccount );
  writeln('D=',dcount );
  writeln('E=',ecount );
  writeln('F=',fcount );
  writeln('G=',gcount );
  writeln('H=',hcount );
  writeln('I=',icount );
  writeln('J=',jcount );
  writeln('k=',kcount );
  writeln('L=',lcount );
  writeln('M=',mcount );
  writeln('N=',ncount );
  writeln('O=',ocount );
  writeln('P=',pcount );
  writeln('Q=',qcount );
  writeln('R=',rcount );
  writeln('S=',scount );
  writeln('t=',tcount );
  writeln('U=',ucount );
  writeln('V=',vcount );
  writeln('W=',wcount );
  writeln('X=',xcount );
  writeln('Y=',ycount );
  writeln('Z=',zcount );
  readln;




end.

