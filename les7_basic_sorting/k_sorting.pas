type Tarr = array[1..1000] of longint;


procedure read_arr(var arr:Tarr;var N:longint);
var i :longint;
begin
  read(N);
  for i := 1 to N do
  begin
    read(arr[i]);
  end;
end;

function is_sorted(arr:Tarr; N:longint):boolean;
var i:longint; 
begin
  i := 1;
  while (i < N) and (arr[i] <= arr[i + 1]) do
  begin
    inc(i);
  end;
  is_sorted := i = N
end;





procedure swap(var x,y:longint);
var temp:longint;
begin
  temp := x;
  x := y;
  y := temp;
end;






function cnt_operations(var arr:Tarr; N, diff:longint):longint;
var i, res:longint; sorted:boolean;
begin
  res := 0;
  sorted := false;
  while (not sorted) do
  begin
    sorted := true;
    for i := 1 to N - diff do
    begin
      if arr[i] > arr[i + diff]
      then begin
        swap(arr[i], arr[i + diff]);
        sorted := false;
        inc(res);
      end;
    end;
  end;
  cnt_operations := res;
end;

  


var arr:Tarr; N, diff, cnt_oper:longint;
begin
  read_arr(arr, N);
  read(diff);
  cnt_oper := cnt_operations(arr, N, diff);
  if is_sorted(arr, N)
  then writeln(cnt_oper)
  else writeln(-1);
end.
