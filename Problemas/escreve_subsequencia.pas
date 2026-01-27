(* escreveSubseq.pas
 Faça um programa que escreva todas as subsequencias de uma sequencia. 
 P. ex. se a sequencia for 
    10 3  4  56  15
 a saida deve ser:  
10
3
4
56
15
10 3
3 4
4 56
56 15
10 3 4
3 4 56
4 56 15
10 3 4 56
3 4 56 15
10 3 4 56 16
*)
program escreve_subsequencia;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    tam, tamsub : integer;

procedure le_vetor(var v : tpvetor; m : integer);
var
    i : integer;
begin
    i := INI;
    while (i <= m) and (i <= MAX) do
    begin
        read(v[i]);
        i := i + 1;
    end;
end;

procedure imprime_subseq(var v : tpvetor; tamsub, n : integer);
var
    i : integer;
begin
    for i := n to n+tamsub-1 do
        write(v[i], ' ');
    writeln;
end;

procedure seleciona_subseq(var v : tpvetor; tam, tamsub : integer);
var
    i : integer;
begin
    for i := INI to tam-tamsub+1 do
        imprime_subseq(v, tamsub, i);
end;

begin
    read(tam);            //prof faz ate 0 -> ele nao entra na sequencia
    le_vetor(v1, tam);
    for tamsub:= INI to tam do
        seleciona_subseq(v1, tam, tamsub);    //poderia ser escreve_subseq
end.