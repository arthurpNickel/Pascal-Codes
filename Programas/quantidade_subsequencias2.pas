(* qtdSubSeq.pas
Para cada tamanho de subsequencia crescente obter a quantidade de subsequencias existentes.
Considere que a sequencia termina quando for digitado o número zero e que serão digitados no máximo 100 inteiros.
Entrada:  32 -15 4 17 -20 10 -2 40 -10
Saida:
2 sequencia(s) de tamanho 1    (32  e -10)
2 sequencia(s) de tamanho 2    (-20,10  e -2,40)
1 sequencia(s) de tamanho 3    (-15,4,17)
*)
program quantidade_subsequencias2;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    cont, seq, ult, n : integer;

procedure incrimenta_tamanho(var seq : integer; var v : tpvetor);
begin
    v[seq] := v[seq] + 1;
    seq := 1;
end;

procedure le_sequencia(n, ult : integer; var seq : integer; var v : tpvetor);
begin
    if n > ult then
        seq := seq + 1
    else
        incrementa_tamanho(seq, v);
end;

procedure imprime_vetor(var v : tpvetor; cont : integer);
var
    i : integer;
begin
    for i := INI to cont do
        if v[i] > 0 then
            writeln(v[i], ' sequencias de tamanho: ', i);
end;

begin
    read(n);
    cont := 0; ult := n; seq := 0;
    while (n <> 0) and (cont <= MAX) do
    begin
        le_sequencia(n, ult, seq, v1);
        ult := n; cont := cont + 1;
        read(n);
    end;
    v1[seq] := v1[seq] + 1;
    imprime_vetor(v1, cont);
end.