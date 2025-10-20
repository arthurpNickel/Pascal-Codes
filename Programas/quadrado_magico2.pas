(*
Seguindo o racíocinio do exercício sobre quadrado mágico. Crie um programa em Free Pascal que leia um inteiro n que 
representa o tamanho do lado de uma matriz A e uma matriz A(n x n) que representa o quadrado e imprima quantas matrizes n
ão triviais (isto é, não pode ser a matriz que é constituida por apenas um elemento, uma linha e uma coluna) formam um 
quadrado mágico a partir da matriz fornecida.

Exemplo de entrada:
6
2 7 6 6 7 2
9 5 1 1 5 9
4 3 8 8 3 4
4 9 2 2 9 4
3 5 7 7 5 3
8 1 6 6 1 8

Saída esperada para a entrada acima:
5
*)

program quadrado_magico2;
const
    INI = 1;
    MAX = 200;
type
    tpvetor = array [INI..MAX] of integer;
    tpmatriz = array [INI..MAX] of tpvetor;
var
    n, tam_quad, num_quadrados : integer;
    m1 : tpmatriz;

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := INI to k do
        for j := INI to l do
            read(w[i,j]);
end;

function soma_linha(var v : tpvetor; tam, colIni : integer):integer;
var
    soma, i : integer;
begin
    soma := 0;
    for i := colIni to colIni+tam-1 do
        soma := soma + v[i];
    soma_linha := soma;
end;

function linhas_iguais(var m : tpmatriz; modelo, tam, linIni, colIni : integer): boolean;
var
    i : integer;
    flag : boolean;
begin
    i := linIni+1; flag := true;  //evitar calculo da primeira linha novamente
    while (i <= linIni+tam-1) and flag do  //tamCol
    begin
        if modelo <> soma_linha(m[i], tam, colIni) then  //tamLin
            flag := false;
        i := i + 1;
    end;
    linhas_iguais := flag;
end;

function soma_coluna(var m : tpmatriz; tam, col, linIni : integer):integer;
var
    soma, i : integer;
begin
    soma := 0;
    for i := linIni to linIni+tam-1 do
        soma := soma + m[i, col];
    soma_coluna := soma;
end;

function colunas_iguais(var m : tpmatriz; modelo, tam, linIni, colIni : integer): boolean;
var
    j : integer;
    flag : boolean;
begin
    j := colIni; flag := true;
    while (j <= colIni+tam-1) and flag do  //tamCol
    begin
        if modelo <> soma_coluna(m, tam, j, linIni) then  //tamLin
            flag := false;
        j := j + 1;
    end;
    colunas_iguais := flag;
end;

function diagonais_iguais(var m : tpmatriz; modelo, tam, linIni, colIni : integer): boolean;
var
    soma_principal, soma_secundaria, i : integer;
begin
    soma_principal := 0; soma_secundaria := 0;
    for i := 0 to tam-1 do
    begin
        soma_principal := soma_principal + m[linIni+i, colIni+i];   
        soma_secundaria := soma_secundaria + m[linIni+tam-(1+i), colIni+i];  // parte mais dificil!!!
    end;
    diagonais_iguais := (modelo = soma_principal) and (modelo = soma_secundaria) //assim ou if/else?
end;

function eh_quadrado_magico(var m : tpmatriz; tam, linIni, colIni : integer): boolean;
var
    modelo : integer;
begin
    modelo:= soma_linha(m[linIni], tam, colIni);
    if linhas_iguais(m, modelo, tam, linIni, colIni) and 
       colunas_iguais(m, modelo, tam, linIni, colIni) and 
       diagonais_iguais(m, modelo, tam, linIni, colIni) 
    then
        eh_quadrado_magico := true
    else
        eh_quadrado_magico := false;
end;

function conta_quadrados(var m : tpmatriz; tam, N : integer):integer;
var
    soma, linCanto, colCanto : integer;
begin
    soma := 0;
    for linCanto := INI to N-tam+1 do 
        for colCanto := INI to N-tam+1 do  // + linha anterior-> canto superior esquerdo
            if eh_quadrado_magico(m, tam, linCanto, colCanto) then
                soma := soma + 1;
    conta_quadrados := soma;
end;

begin
    read(n);
    le_matriz(m1, n, n);
    num_quadrados := 0;
    for tam_quad := 2 to n do   //seta tamanho dos quadrados
        num_quadrados := num_quadrados + conta_quadrados(m1, tam_quad, n);
    writeln(num_quadrados);
end.