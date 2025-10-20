(* qtdSubSeq.pas
Para cada tamanho de subsequencia crescente obter a quantidade de subsequencias existentes.
Considere que a sequencia termina quando for digitado o número zero e que serão digitados no máximo 100 inteiros.
Entrada:  32 -15 4 17 -20 10 -2 40 -10
Saida:
2 sequencia(s) de tamanho 1    (32  e -10)
2 sequencia(s) de tamanho 2    (-20,10  e -2,40)
1 sequencia(s) de tamanho 3    (-15,4,17)
*)
program quantidade_subsequencias;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    tam, seq, ult, n : integer;

procedure imprime_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        if v[i] > 0 then
            writeln(v[i], 'sequencias de tamanho: ', i);
end;

procedure zera_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        v[i] := 0;
end;

begin
    zera_vetor(v1);
    read(n);
    seq := 0; ult := n; tam := 0;
    while (n <> 0) and (tam <= MAX) do
    begin
        if ult <= n then 
            seq := seq + 1
        else
        begin
            v1[seq] := v1[seq] + 1;
            seq := 1;
        end;
        tam := tam + 1;
        read(n);
    end;
    imprime_vetor(v1, tam);
end.