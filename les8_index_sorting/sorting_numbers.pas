type count = array[1..9] of longint;



procedure read_cnt(var cnt:count);
var val:longint;
begin
  read(val);
  while (val <> 0) do
  begin
    inc(cnt[val]);
    read(val);
  end;
end;

procedure write_cnt(var cnt:count);
var i :longint;
begin
  for i := 1 to 9 do
  begin
    write(cnt[i], ' ');
  end;
  writeln();
end;



function cnt_elements(cnt:count):longint;
var i, res:longint;
begin
  res := 0;
  for i := 1 to 9 do
  begin
    res := res + cnt[i];
  end;
  cnt_elements := res;
  
end;


procedure write_sorted_arr(cnt:count);
var i, j:longint;
begin
  for i := 1 to 9 do
  begin
    for j := 1 to cnt[i] do
    begin
      write(i, ' ');
    end;
  end;
end;

  

var cnt:count;

begin
  read_cnt(cnt);
  write_cnt(cnt);
  writeln(cnt_elements(cnt));
  write_sorted_arr(cnt);
end.
