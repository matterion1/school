type count = array[0..1000] of longint;
type Tarr = array[1..5000000] of longint;


procedure read_cnt(var cnt:count; var N, modval:longint);
var i, val :longint;
begin
  read(N, modval);
  for i := 1 to N do
  begin
    inc(cnt[(42 * i * i + 37 * i + 25) mod modval]);
  end;
end;





procedure form_sorted_arr(var arr:Tarr; cnt:count; modval:longint);
var i, j, k:longint;
begin
  k := 1;
  for i := 0 to modval do
  begin
    for j := 1 to cnt[i] do
    begin
      arr[k] := i;
      inc(k);
    end;
  end;
end;

  

var cnt:count; N, modval, index:longint; arr:Tarr;

begin
  read_cnt(cnt, N, modval);
  read(index);
  form_sorted_arr(arr, cnt, modval);
  writeln(arr[index]);
end.
