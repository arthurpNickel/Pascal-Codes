(*
Fazer um programa em Free Pascal que leia do teclado dois números naturais 0 < n, m ≤ 100. Em seguida, leia duas sequências de respectivamente n e m números também naturais, sendo garantidamente m < n.
Seu programa deve determinar quantas vezes a segunda sequência ocorre na primeira.

Exemplo de entrada 1:
7
2
18 23 6 14 6 31 13
12 20

Saı́da esperada:
0

Exemplo de entrada 2:
9
4
18 23 6 14 6 18 23 6 14
18 23 6 14

Saı́da esperada:
2

Exemplo de entrada 3:
30
3
2 4 2 1 6 1 7 2 9 10 2 4 2 1 8 11 12 13 2 7 1 5 6 1 3 2 4 2 4 2
2 4 2

Saı́da esperada:
4
*)
program ocorrencias;
const
    INI = 1;
    MAX = 200;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1, vsub : tpvetor;
    tam, tamsub : integer;

procedure le_vetor (var v : tpvetor; tamanho : integer);
var
    i : integer;
begin
    for i:= INI to tamanho do
        read(v[i]);
end;

function ocorrencias(var v1, vsub : tpvetor; tam, tamsub : integer):integer;
var
    acumulador, i, k, l : integer;
    ocorre : boolean;
begin
    acumulador:= 0;
    for i := INI to tam-tamsub+1 do
    begin
        ocorre := true; k := INI; l := i;
        while (l <= i + tamsub-1) and ocorre do
        begin
            if v1[l] <> vsub[k] then
                ocorre := false;
            k := k + 1; l := l + 1;
        end;
        if ocorre then
            acumulador := acumulador + 1;
    end;
    ocorrencias := acumulador;
end;

begin
    read(tam, tamsub);
    le_vetor(v1, tam);
    le_vetor(vsub, tamsub);
    write(ocorrencias(v1, vsub, tam, tamsub));
end.