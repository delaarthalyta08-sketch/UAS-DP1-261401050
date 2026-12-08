program soal5;
var
    n, i, a, b, c, menu: integer;
    jumlah : real;

begin
    jumlah := 0;

repeat 
    writeln('1. Hitung Faktorial N!');
    writeln('2. Cek Bilangan Ganjil/Genap');
    writeln('3. Hitung Rata-Rata 3 Nilai');
    writeln('4. Keluar'); readln(menu);

    case menu of
        1: begin
            write('Input nilai :'); readln(a);
            write('Input nilai kedua :'); readln(b);
            jumlah := a + b;
            writeln('Totalnya adalah ', jumlah:0:2);
           end;
        2: begin
            write('Input nilai :'); readln(i);
            if i mod 2 = 0 then
                writeln('Nilai Genap');
            else
                writeln('Nilai Ganjil');
            end;
            writeln('Nilainya adalah ', i);
           end;
        3: begin
            write('Input nilai pertama :'); readln(a);
            write('Input nilai kedua :'); readln(b);
            write('Input nilai ketiga :'); readln(c);
            hasiljumlah := (a + b + c)/3;
            writeln('Totalnya adalah ', jumlah:0:2);
           end;
        4: begin
            write('Terima kasih!'); 
           end;
    else 
        writeln('Pilihan tidak valid!');
    end;  
    until menu = 4;
end.
// maaf bang rata-rata codingan dela errornya di else... T T//