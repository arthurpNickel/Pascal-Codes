(* somaMedia.pas
Faça um programa em Pascal que leia duas sequências de 100
inteiros quaisquer (cada uma). O seu programa deve calcular e
imprimir:
a soma dos vetores
quantos valores em cada sequência são maiores, iguais e
menores que a média
*)
program soma_media;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1, v2, vsoma : tpvetor;
    media : real;

procedure le_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        read(v[i]);
end;

procedure soma_e_media(var vA, vB, vS : tpvetor; var media : real);  (*Poderia ser uma function*)
var 
    i : integer;
    soma : longint;
begin
    soma := 0;
    for i := INI to MAX do
    begin
        vS[i] := vA[i] + vB[i];
        soma := soma + vS[i];
    end;
    media := soma/(MAX-INI+1);
end;

procedure compara_com_media(var v : tpvetor; media : real);
var
    i, maiores, menores, iguais : integer;
begin
    maiores := 0; menores := 0; iguais := 0;
    for i := INI to MAX do
        if v[i] > media then
            maiores := maiores + 1
        else if v[i] = media then
            iguais := iguais + 1
        else
            menores := menores + 1;
    writeln('maiores que a media: ', maiores);   (*a prof escreve tudo no programa principal*)
    writeln('iguais a media: ', iguais); 
    writeln('menores que a media: ', menores);
end;

begin
    le_vetor(v1);
    le_vetor(v2);
    soma_e_media(v1, v2, vsoma, media);
    writeln('Primeira sequência: ');
    compara_com_media(v1, media);   
    writeln('Segunda sequência: ');
    compara_com_media(v2, media);
end.