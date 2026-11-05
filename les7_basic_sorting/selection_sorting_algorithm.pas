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

function min_element(var arr:Tarr; N, first:longint):longint;
var i,etalon:longint;
begin
  etalon := first;
  for i := first + 1 to N do
  begin
    if arr[i] < arr[etalon]
    then etalon := i;
  end;
  min_element := etalon;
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

function cnt_swaps_selection(var arr:Tarr; N:longint):longint;
var i, index, first_pos,swaps:longint;
begin
  swaps := 0;
  first_pos := 1;
  for i := 1 to N - 1 do
  begin
    index := min_element(arr, N, i);
    if i <> index
    then if first_pos = i
         then begin
           inc(swaps);
           first_pos := index;
         end
         else if first_pos = index
              then begin
                     inc(swaps);
                     first_pos := i;
              end;
    swap(arr[i],arr[index]);
  end;
  cnt_swaps_selection := swaps;
end;



var arr:Tarr; N:longint;
begin
  read_arr(arr, N);
  writeln(cnt_swaps_selection(arr, N));
end.
