(* comparaSeq.pas
Escreva um programa que leia duas sequencias de N inteiros, onde N é no máximo 100.
Seu programa deve determinar quantos elementos nas duas sequencias tem:
1) o mesmo valor nas posicoes correspondentes
2) o mesmo valor, mas nas posicoes invertidas, por exemplo o primeiro de v1 é igual ao último de v2
3) valores que são múltiplos (mas não correspondentes) em posicoes correspondentes.

Exemplo:
Entrada:
7
10 20 40 44 23 22 4
10  11 22 2  23 20 10
Saída
Iguais em posicoes correspondentes: 2
Iguais em posicoes invertidas: 2
Multiplos em posicoes correspondentes: 1
*)
program compara_sequencias;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1,v2 : tpvetor;
    n, correspondentes, invertidos, multiplos : integer;

procedure le_vetor(var v : tpvetor; m : integer);
var
    i : integer;
begin
    i := INI;
    while (i <= m) and (i <= MAX) do       //ela fez so um for simples-> chat disse que to certo
    begin
        read(v[i]);
        i := i + 1;
    end;
end;

procedure compara_sequencias(var vA, vB : tpvetor; var c, inv, mu: integer; m: integer); //prof envia var de msm nome que as globais
var                                                                             // tirando isso, igual
    i : integer;
begin
    c := 0; inv := 0; mu := 0;
    for i := INI to m do
    begin
        if vA[i] = vB[i] then
            c := c + 1
        else if (vA[i] mod vB[i] = 0) or (vB[i] mod vA[i] = 0) then
            mu := mu + 1;
        if vA[i] = vB[n-i+1] then
            inv := inv + 1;
    end;
end;
begin   (*igual da prof*)
    read(n);
    le_vetor(v1, n);
    le_vetor(v2, n);
    compara_sequencias(v1, v2, correspondentes, invertidos, multiplos, n);
    writeln('Iguais em posicoes correspondentes: ', correspondentes);
    writeln('Iguais em posicoes invertidas: ', invertidos);
    writeln('Multiplos em posicoes correspondentes: ', multiplos);
end.