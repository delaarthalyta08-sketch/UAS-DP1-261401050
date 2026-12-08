program soal1;
var
  tinggiSegitiga, nomorBaris, nomorKolom: integer;
begin
  repeat
    write('Masukkan N (1-20): ');
    readln(tinggiSegitiga);
    if (tinggiSegitiga < 1) or (tinggiSegitiga > 20) then
      writeln('Input tidak valid!');
  until (tinggiSegitiga >= 1) and (tinggiSegitiga <= 20);

  for nomorBaris := 1 to tinggiSegitiga do
  begin
    for nomorKolom := 1 to nomorBaris do
        if nomorBaris mod 2 = 0 then
        begin
            write('1');
        else
            write('0');
    writeln;
  end;
end.