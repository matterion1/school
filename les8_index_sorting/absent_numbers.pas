type count = array[0..9] of longint;



procedure fill_array(var cnt:count; N:longint);
begin
  if N = 0
  then inc(cnt[0]);
  while N <> 0 do
  begin
    inc(cnt[N mod 10]);
    N := N div 10;
  end;
end;

procedure write_absent_numbers(cnt:count);
var i:longint; is_printed:boolean;
begin
  is_printed := false;
  for i := 0 to 9 do
  begin
    if cnt[i] = 0
    then begin
      write(i, ' ');
      is_printed := true;
    end;
  end;
  if (not is_printed)
  then write(0, ' ', 0);
end;



  

var cnt:count; N:longint;

begin
  read(N);
  fill_array(cnt, N);
  write_absent_numbers(cnt);
end.
