program Soal4;
type
  TMahasiswa = record
    NIM, Nama : string;
    Tugas, UAS, Akhir : real;
  end;

var
  mhs : array[1..5] of TMahasiswa;
  i, n, lulus, tertinggi : integer;
begin
  repeat
    write('Jumlah mahasiswa (1-5): '); readln(n);
    if (n < 1) or (n > 5) then
      writeln('Input tidak valid!');
  until (n >= 1) and (n <= 5);

  for i := 1 to n do
  begin
    writeln('Data mahasiswa ke-', i);
    write('  NIM   : '); readln(mhs[i].NIM);
    write('  Nama  : '); readln(mhs[i].Nama);
    write('  Tugas : '); readln(mhs[i].Tugas);
    write('  UAS   : '); readln(mhs[i].UAS);
    mhs[i].Akhir := 0.4 * mhs[i].Tugas + 0.6 * mhs[i].UAS;
  end;

  tertinggi := 1;
  lulus := 0;
  for i := 1 to n do
  begin
    if mhs[i].Akhir > mhs[tertinggi].Akhir then
      tertinggi := i;
    if mhs[i].Akhir >= 65 then
      lulus := lulus + 1;
  end;

  writeln;
  writeln('No  NIM         Nama            Akhir');
  for i := 1 to n do
    writeln(i:2, '  ', mhs[i].NIM:10, '  ', mhs[i].Nama:14, '  ', mhs[i].Akhir:6:2);
  writeln;
  writeln('Nilai tertinggi : ', mhs[tertinggi].Nama, ' (', mhs[tertinggi].Akhir:0:2, ')');
  writeln('Jumlah lulus    : ', lulus);
  readln;
end.
