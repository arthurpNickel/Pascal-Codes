//ARRUMAR ESSE CODIGO - QUASE DO ZERO -> add inicio e fiz da maior soma
(* 
Obter a maior soma de subsequencias de uma sequencia

Exemplo de execução:
Entre com uma sequencia terminada com  0: 32 -15 4 17 -20 10 -2 40 -10 0
Maior soma = 66
   32  -15    4   17  -20   10   -2   40
*)
program maior_soma;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    tam, tamsub, maiorsoma : integer;

procedure le_vetor(var v : tpvetor; var tam : integer);
var
    n : integer;
begin
    tam := 1;
    read(n);
    while (n <> 0) and (tam <= MAX) do
    begin
        v[tam] := n;
        tam := tam + 1;
        read(n);
    end;
    tam := tam-1;
end;

procedure calcula_soma(var v : tpvetor; tamsub, n : integer; var maiorsoma : integer); //procedure muito coco
var
    i, soma : integer;
begin
    soma := 0;
    for i := n to n+tamsub-1 do
        soma := soma + v[i];
    if soma > maiorsoma then
        maiorsoma := soma;
end;

procedure seleciona_subseq(var v : tpvetor; tam, tamsub : integer);
var
    i : integer;
begin
    for i := INI to tam-tamsub+1 do
        calcula_soma(v, tamsub, i, maiorsoma);
end;

begin
    le_vetor(v1, tam);
    for tamsub:= INI to tam do
        seleciona_subseq(v1, tam, tamsub);
    writeln(maiorsoma);
end.