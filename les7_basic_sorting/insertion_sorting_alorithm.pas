type Tarr = array[1..1000] of longint;


procedure read_arr(var arr:Tarr; var N:longint);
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
  is_sorted := (i = N)
end;

procedure write_arr(var arr:Tarr; var N:longint);
var i :longint;
begin
  for i := 1 to N do
  begin
    write(arr[i], ' ');
  end;
  writeln();
end;


procedure swap(var x,y:longint);
var temp:longint;
begin
  temp := x;
  x := y;
  y := temp;
end;

procedure insertion (var arr:Tarr;N:longint);
var i, j, etalon:longint; swaped:boolean;
begin
  for i := 2 to N do
  begin
    swaped := false;
    j := i - 1;
    etalon := arr[i];
    while (j >= 1) and (arr[j] > etalon) do
    begin
      arr[j+1] := arr[j];
      dec(j);
      swaped := true;
    end;
    arr[j+1] := etalon;
    if swaped
    then write_arr(arr, N);
  end;
end;



var arr:Tarr; N:longint;
begin
  read_arr(arr, N);
  if is_sorted(arr, N)
  then writeln('The array is already sorted')
  else insertion(arr, N);
end.
