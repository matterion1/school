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



procedure write_2_arr(var arr1, arr2, arr:Tarr; var N:longint);
var i, cnt1, cnt2:longint;
begin
  cnt1 := 1;
  cnt2 := 1;
  for i := 1 to N do
  begin
    if abs(arr[i]) mod 2 = 0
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




var arr, arrodd, arreven:Tarr; N, cnt_odd, cnt_even, i:longint;
begin
  read_arr(arr, N);
  cnt_even := 0;
  cnt_odd := 0;
  for i := 1 to N do
  begin
    if abs(arr[i]) mod 2 = 0
    then begin
      inc(cnt_even);
      arreven[cnt_even] := arr[i];
    end
    else begin
      inc(cnt_odd);
      arrodd[cnt_odd] := arr[i];
   end;
  end;
  
  selection_not_fall(arrodd, cnt_odd);
  selection_not_fall(arreven, cnt_even);
  
  write_2_arr(arreven, arrodd, arr, N);
end.
