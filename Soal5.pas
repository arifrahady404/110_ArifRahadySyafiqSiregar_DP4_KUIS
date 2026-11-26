program NilaiMahasiswa;
uses crt;

var
  nama: array[1..50] of string;
  nilai_akhir: array[1..50] of real;
  n, i: integer;
  uts, uas, tugas, total, rata, tertinggi, terendah: real;

function HitungNilaiAkhir(u, a, t: real): real;
begin
  HitungNilaiAkhir := (0.30 * u) + (0.40 * a) + (0.30 * t);
end;

function TentukanGrade(na: real): char;
begin
  if na >= 85 then
    TentukanGrade := 'A'
  else if na >= 70 then
    TentukanGrade := 'B'
  else if na >= 55 then
    TentukanGrade := 'C'
  else if na >= 40 then
    TentukanGrade := 'D'
  else
    TentukanGrade := 'E';
end;

begin
  clrscr;
  repeat
    write('Jumlah mahasiswa (N) : ');
    readln(n);
    if (n < 1) or (n > 50) then
      writeln('Jumlah harus 1-50! Input ulang.');
  until (n >= 1) and (n <= 50);

  for i := 1 to n do
  begin
    writeln('Mahasiswa ke-', i);
    write('Nama  : ');
    readln(nama[i]);

    repeat
      write('UTS   : ');
      readln(uts);
      if (uts < 0) or (uts > 100) then
        writeln('Nilai harus 0-100! Input ulang.');
    until (uts >= 0) and (uts <= 100);

    repeat
      write('UAS   : ');
      readln(uas);
      if (uas < 0) or (uas > 100) then
        writeln('Nilai harus 0-100! Input ulang.');
    until (uas >= 0) and (uas <= 100);

    repeat
      write('Tugas : ');
      readln(tugas);
      if (tugas < 0) or (tugas > 100) then
        writeln('Nilai harus 0-100! Input ulang.');
    until (tugas >= 0) and (tugas <= 100);

    nilai_akhir[i] := HitungNilaiAkhir(uts, uas, tugas);
  end;

  writeln('===== HASIL =====');
  total := 0;
  tertinggi := nilai_akhir[1];
  terendah := nilai_akhir[1];

  for i := 1 to n do
  begin
    writeln(i, '. ', nama[i], ': ', nilai_akhir[i]:0:2);
    writeln('   Grade ', TentukanGrade(nilai_akhir[i]));
    total := total + nilai_akhir[i];

    if nilai_akhir[i] > tertinggi then
      tertinggi := nilai_akhir[i];
    if nilai_akhir[i] < terendah then
      terendah := nilai_akhir[i];
  end;

  rata := total / n;
  writeln('Rata-rata kelas : ', rata:0:2);
  writeln('Nilai tertinggi : ', tertinggi:0:2);
  writeln('Nilai terendah  : ', terendah:0:2);
  readln;
end.