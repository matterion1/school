type row = array[1..10] of longint;
type Tarr = array[1..100] of row;


procedure swap(var x, y:row);
var temp:row;
begin
  temp := x;
  x := y;
  y := temp;
end;



procedure read_arr(var arr:Tarr; var N:longint);
var i, j:longint;
begin
  read(N);
  for i := 1 to N do
  begin
    for j := 1 to 10 do
    begin
      read(arr[i, j]);
    end;
  end;
end;

procedure write_arr(var arr:Tarr; N:longint);
var i,j:longint;
begin
  for i := 1 to N do
  begin
    for j := 1 to 10 do
    begin
      write(arr[i,j],' ');
    end;
    writeln();
  end;
end;

function compare(row1, row2:row):boolean;
var i:longint;
begin
  i := 1;
  while (i <= 10) and (row1[i] = row2[i]) do
  begin
    inc(i);
  end;
  if i = 10
  then compare := false
  else compare := row1[i] > row2[i];
end;




procedure bubble(var arr:Tarr; N:longint);
var i:longint; sorted:boolean;
begin
  sorted := false;
  while (not sorted) do
  begin
    sorted := true;
    for i := 1 to N - 1 do
    begin
      if compare(arr[i], arr[i + 1])
      then begin
        swap(arr[i], arr[i + 1]);
        sorted := false;
      end;
    end;
  end;
end;



var arr:Tarr; N:longint;
begin
  read_arr(arr, N);
  bubble(arr, N);
  write_arr(arr, N);
end.
