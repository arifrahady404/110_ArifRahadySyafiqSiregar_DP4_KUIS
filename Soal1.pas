program KonversiWaktu;
uses crt;

var
  jam, menit, detik, input: real;

begin
  clrscr;
  write('Masukkan Detik (input): ');
  readln(input);

  jam := (input/60);
  menit := 60 * input;
  detik := input;

  writeln;
  write('jam ', jam:0:0);
  write('menit ', menit:0:0);
  write('detik ', detik:0:0);
  readln;
end.