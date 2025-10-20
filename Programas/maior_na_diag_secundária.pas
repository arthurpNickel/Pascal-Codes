(*
2. escrever um programa que leia uma matriz quadrada de dimensão N e troca o valor da diagonal secundária pelo maior 
elemento da linha correspondente.

Exemplo de entrada
4               
 8 17 12  4    
 9 33 44 48
10  7 50  3
71  8 44  7

Exemplo de saida
 8  4 12 17    
 9 33 48 44
10 50  7  3
71  8 44  7
*)
program maior_na_diag_secundaria;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
    tpmatriz = array [INI..MAX] of tpvetor;
var
    n, i, ind_maior : integer;
    w1 : tpmatriz;

procedure le_matriz(var w : tpmatriz; k : integer);
var
    a, b : integer;
begin
    for a := INI to k do
        for b := INI to k do
            read(w[a,b]);
end;

function busca_maior(var v : tpvetor; n : integer):integer;
var
    a, maior: integer;
begin
    maior := INI;
    for a := INI + 1 to n do
        if v[a] > v[maior] then
            maior := a;
    busca_maior := maior;
end;

procedure troca(var a, b: integer);
var
    aux: integer;
begin
    aux := a;
    a := b;
    b := aux;
end;

procedure imprime_matriz(var w : tpmatriz; k : integer);
var
    a, b : integer;
begin
    for a := INI to k do
    begin
        for b := INI to k do
            write(w[a,b]:4);   
        writeln
    end;
end;

begin
    read(n);
    le_matriz(w1, n);
    for i := INI to n do
    begin
        ind_maior := busca_maior(w1[i], n);  
        if w1[i,ind_maior] <> w1[i,n-i+1] then
            troca(w1[i,n-i+1], w1[i, ind_maior]); //mudei passagem para diag secundária
    end;
    imprime_matriz(w1, n);
end.