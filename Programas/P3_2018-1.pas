program P3_2018_1;
const
    MAX = 200;
type
    tpmatriz = array[1..MAX,1..MAX] of integer;
var
    m1 : tpmatriz;
    i, j, n, tamX : integer;
    achou : boolean;

//questão 2

procedure ler_matriz(var M : tpmatriz; N : integer);
var
    k, l : integer;
begin
    for k := 1 to N do
        for l := 1 to N do
            read(M[k,l]);
end;

procedure imprimir_matriz(var M : tpmatriz; N : integer);
var
    k, l : integer;
begin
    for k := 1 to N do
    begin
        for l := 1 to N do
            write(M[k,l]:4);
        writeln;
    end;
end;

//tinha errado feio nessa verificação
function achar_X(var M : tpmatriz; N, linIni, colIni, tam : integer): boolean;
var
    k : integer; //poderia ter feito variável "valor" para guardar M[linIni,colIni]
    eh_X : boolean;
begin
    k := 0; eh_X := true;
    while (k <= tam-1) and eh_X do
    begin
        eh_X := (M[linIni+k,linIni+k] = M[linIni,colIni]) and   //verifica diagonal principal
                (M[linIni+tam-(1+k), colIni+k] = M[linIni,colIni]);  //verifica diagonal secundária
        k := k + 1;
    end;
    achar_X := eh_X;
end;

procedure inverte_cor(var M : tpmatriz; N : integer);
var
    max, k, l : integer;
begin
    max := M[1,1];
    for k := 1 to N do   //busca número máximo
        for l := 1 to N do
            if M[k,l] > max then
                max := M[k,l];
    for k := 1 to N do
        for l := 1 to N do
            M[k,l] := max-M[k,l];
end;

//Questão 1
begin
    read(n);
    ler_matriz(m1, n);
    imprimir_matriz(m1, n);
    writeln;
    tamX := 2; achou := false;
    //poderia ter modularizado mais
    while (tamX <= n) and not achou do //possibilidades de tamanho
    begin
        i := 1;
        while (i <= n-tamX+1) and not achou do //percorre linhas
        begin
            j := 1;
            while (j <= n-tamX+1) and not achou do //percorre colunas
            begin
                achou := achar_X(m1, n, i, j, tamX);
                j := j + 1;
            end;
            i := i + 1;
        end;
        tamX := tamX + 1;
    end;
    if achou then
        inverte_cor(m1, n);
    imprimir_matriz(m1, n);
end.