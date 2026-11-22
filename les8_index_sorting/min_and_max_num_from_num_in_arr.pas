type count = array[0..9] of longint;



procedure read_cnt(var cnt:count; var N:longint);
var i, val :longint;
begin
  read(N);
  for i := 1 to N do
  begin
    read(val);
    inc(cnt[val]);
  end;
  
end;

procedure write_max_number(cnt:count);
var i, j:longint; printed:boolean;
begin
  for i := 9 downto 1 do
  begin
    for j := 1 to cnt[i] do
    begin
      write(i);
    end;
  end;
  if (not printed)
  then write(0)
  else begin
    for i := 1 to cnt[0] do
    begin
      write(0);
    end;
  end;
  writeln;
end;



procedure write_min_number(cnt:count);
var i, j:longint; printed:boolean;
begin
  printed := false;
  for i := 1 to 9 do
  begin
    for j := 1 to cnt[i] do
    begin
      write(i);
      while (cnt[0] > 0) do
      begin
        write(0);
        dec(cnt[0]);
      end;
      printed := true;
    end;
  end;
  if (not printed) 
  then write(0);
  writeln();
end;





  

var cnt:count; N:longint;

begin
  read_cnt(cnt, N);
  write_min_number(cnt);
  write_max_number(cnt);
end.
