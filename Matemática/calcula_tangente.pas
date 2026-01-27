program calcula_tangente;
var
    angulo, tg : real;

function calcula_sen (x : real) : real;
var
    sinal, i, cont : integer;
    den : longint;
    num, sen : real;
begin
    sinal := 1; num := x; den := 1; i := 1; cont := 1; sen := 0;
    for cont := 1 to 7 do
    begin
        sen := sen + sinal*num/den;
        sinal := -sinal;
        num := num*x*x;
        den := den*(i+1)*(i+2);
        i := i + 2;
    end;
    calcula_sen := sen;
end;

function calcula_cos (x : real) : real;
var
    sinal, i, cont : integer;
    den : longint;
    num, cos : real;
begin
    sinal := 1; num := 1; den := 1; i := 0; cos := 0;
    for cont := 1 to 7 do
    begin
        cos := cos + sinal*num/den;
        sinal := -sinal;
        num := num*x*x;
        den := den*(i+1)*(i+2);
        i := i + 2;
    end;
    calcula_cos := cos;
end;

function existe_tangente(x : real; var y : real): boolean;
var
    cosx: real;
begin
    existe_tangente := true;
    cosx := calcula_cos(x);
    if abs(cosx) < 0.000001 then
        existe_tangente := false
    else
        y := calcula_sen(x)/cosx;
end;

begin
    read(angulo);
    writeln(calcula_sen(angulo):0:5);
    writeln(calcula_cos(angulo):0:5);
    if existe_tangente(angulo, tg) then
        writeln(tg:0:5)
    else
        writeln('não existe tangente de ', angulo:0:5);
end.