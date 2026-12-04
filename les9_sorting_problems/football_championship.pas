type res = array[1..4] of longint;
type res_chart= array[1..5000] of res;


procedure swap(var a, b:res);
var temp:res;
begin
  temp := a;
  a := b;
  b := temp;
end;



procedure read_chart(var chart:res_chart; var N:longint);
var i, team1, team2, score1, score2:longint;
begin
  read(N);
  
  for i := 1 to N do
    chart[i, 1] := i;
  
  for i := 1 to (N * (N - 1)) div 2 do
  begin
    read(team1, team2, score1, score2);
    chart[team1, 4] := chart[team1, 4] + score1;
    chart[team2, 4] := chart[team2, 4] + score2;
    chart[team1, 3] := chart[team1, 3] + (score1 - score2);
    chart[team2, 3] := chart[team2, 3] + (score2 - score1);
    if score1 = score2 
    then begin
      inc(chart[team1, 2]);
      inc(chart[team2, 2]);
    end
    else if score1 > score2
         then chart[team1, 2] := chart[team1, 2] + 3
         else chart[team2, 2] := chart[team2, 2] + 3;
  end;
end;



procedure write_res(chart:res_chart; N:longint);
var i:longint;
begin
  for i := 1 to N do
  begin
    writeln(chart[i, 1]);
  end;
end;


function compare(res1, res2:res):boolean;
begin
  if res1[2] <> res2[2]
  then compare := res1[2] < res2[2]
  else if res1[3] <> res2[3]
       then compare := res1[3] < res2[3]
       else compare := res1[4] < res2[4];
end;




procedure bubble(var chart:res_chart; N:longint);
var i:longint; sorted:boolean;
begin
  sorted := false;
  while (not sorted) do
  begin
    sorted := true;
    for i := 1 to N - 1 do
    begin
      if compare(chart[i], chart[i + 1])
      then begin
        swap(chart[i], chart[i + 1]);
        sorted := false;
      end;
    end;
  end;
end;





var chart:res_chart; N:longint;
begin
  read_chart(chart, N);
  bubble(chart, N);
  write_res(chart, N);
end.
