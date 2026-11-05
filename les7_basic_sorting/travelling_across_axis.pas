type Tarr = array[1..1000] of longint;


procedure read_arr(var arr:Tarr;N:longint);
var i :longint;
begin
  for i := 1 to N do
  begin
    read(arr[i]);
  end;
end;

function max_element(var arr:Tarr; N:longint):longint;
var i,etalon:longint;
begin
  etalon := 1;
  for i := 2 to N do
  begin
    if arr[i] >= arr[etalon]
    then etalon := i;
  end;
  max_element := etalon;
end;



procedure swap(var x,y:longint);
var temp:longint;
begin
  temp := x;
  x := y;
  y := temp;
end;

procedure selection(var arr:Tarr; N:longint);
var i, index, first_pos,swaps:longint;
begin
  for i := N downto 2 do
  begin
    index := max_element(arr, i);
    swap(arr[i], arr[index]);
  end;
end;

function cnt_days(arr:Tarr; N, dist:longint):longint;
var i, days, start:longint;
begin
  days := 1;
  start := arr[1];
  for i := 2 to N do
  begin
    if arr[i] - start > dist
    then begin
      inc(days);
      start := arr[i];
    end;
  end;
  cnt_days := days;
end;



var arr:Tarr; N, dist:longint;
begin
  read(N, dist);
  read_arr(arr, N);
  selection(arr, N);
  writeln(cnt_days(arr, N, dist));
end.
