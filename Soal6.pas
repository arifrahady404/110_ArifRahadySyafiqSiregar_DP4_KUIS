program PolaBintangBelahKetupat;
uses crt;

var
  i, j: integer;



begin
  clrscr;
  // Bagian atas: baris 1 sampai 4 (1, 3, 5, 7 bintang)
  for i := 1 to 4 do
  begin
    for j := 1 to (1 * i - 1) do
      write('*');
    writeln;
  end;

  // Bagian bawah: baris 3 turun ke 1 (5, 3, 1 bintang)
  for i := 3 downto 1 do
  begin
    for j := 1 to (1 * i - 1) do
      write('*');
    writeln;
  end;
  
  readln;
end.