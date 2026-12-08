program soal3;
{ Subprogram: Rata, Keterangan, CetakHasil. Main hanya input & panggil. }
var
  nama : string;
  n1, n2, rata, nilai : real;

function HitungNilaiAkhir(tugas, uas : real): real;
begin
  HitungNilaiAkhir := (tugas * 0.4) + (uas * 0.6);
end;

function Keterangan(rata: real): string;
begin
  if nilai >= 65 then
    Keterangan := 'Lulus';
  else
    Keterangan := 'Tidak Lulus';
end;

procedure CekKelulusan(nama: string; nilai: real);
begin
  writeln('Nama       : ', nama);
  writeln('Rata-rata  : ', nilai:0:2);
  writeln('Keterangan : ', Keterangan(nilai));
end;

begin
  write('Nama    : '); readln(nama);
  write('Nilai 1 : '); readln(n1);
  write('Nilai 2 : '); readln(n2);
  rata := HitungNilaiAkhir(n1, n2);
  CetakKelulusan(nama, rata);
  readln;
end.

//help....//