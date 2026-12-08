program soal2;
var
  daftarNilai: array[1..50] of integer;
  jumlahData, indeks: integer;
  totalNilai, nilaiTertinggi, nilaiTerendah, posisiTertinggi: integer;
  rataRata: real;
begin
  repeat
    write('Jumlah data (1-50): ');
    readln(jumlahData);
    if (jumlahData < 1) or (jumlahData > 50) then
      writeln('Input tidak valid!');
  until (jumlahData >= 1) and (jumlahData <= 50);

  for indeks := 1 to jumlahData do
  begin
    write('Nilai ke-', indeks, ': ');
    readln(daftarNilai[indeks]);
  end;

  totalNilai := 0;
  nilaiTertinggi := daftarNilai[1];
  nilaiTerendah := daftarNilai[1];
  posisiTertinggi := 1;

  for indeks := 1 to jumlahData do
  begin
    totalNilai := totalNilai + daftarNilai[indeks];
    if daftarNilai[indeks] > nilaiTertinggi then
    begin
      nilaiTertinggi := daftarNilai[indeks];
      posisiTertinggi := indeks;
    end;
    if daftarNilai[indeks] < nilaiTerendah then
      nilaiTerendah := daftarNilai[indeks];
  end;

  rataRata := totalNilai / jumlahData;

  writeln('Total: ', totalNilai);
  writeln('Rata-rata: ', rataRata:0:2);
  writeln('Tertinggi: ', nilaiTertinggi, ' (data ke-', posisiTertinggi, ')');
  writeln('Terendah: ', nilaiTerendah);
end.