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

function min_element(var arr:Tarr; N:longint):longint;
var i,etalon:longint;
begin
  etalon := 1;
  for i := 2 to N do
  begin
    if arr[i] < arr[etalon]
    then etalon := i;
  end;
  min_element := etalon;
end;

procedure write_2_arr(var arr1, arr2:Tarr; var N:longint);
var i,cnt1, cnt2 :longint;
begin
  cnt1 := 1;
  cnt2 := 1;
  for i := 1 to N do
  begin
    if i mod 2 = 0
    then begin
      write(arr1[cnt1], ' ');
      inc(cnt1);
    end
    else begin
      write(arr2[cnt2], ' ');
      inc(cnt2);
    end;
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


procedure selection_not_fall(var arr:Tarr; N:longint);
var i, index:longint;
begin
  for i := N downto 2 do
  begin
    index := max_element(arr,i);
    swap(arr[i],arr[index]);
  end;
end;

procedure selection_not_inc(var arr:Tarr; N:longint);
var i, index:longint;
begin
  for i := N downto 2 do
  begin
    index := min_element(arr, i);
    swap(arr[i],arr[index]);
  end;
end;


var arr, arrodd, arreven:Tarr; N, cnt_odd, cnt_even, i:longint;
begin
  read_arr(arr, N);
  
  for i := 1 to N do
  begin
    if i mod 2 = 0
    then begin
      arreven[i div 2] := arr[i];
      inc(cnt_even);
    end
    else begin
      arrodd[i div 2 + 1] := arr[i];
      inc(cnt_odd);
   end;
  end;
  
  selection_not_inc(arrodd, cnt_odd);
  selection_not_fall(arreven, cnt_even);
  
  write_2_arr(arreven, arrodd, N);
end.
