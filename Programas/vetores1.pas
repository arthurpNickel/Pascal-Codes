(*
Faça um programa que leia um número inteiro n (0 <= n <= 200) e em seguida leia uma sequência de n valores reais e os 
insira em um vetor de reais.
O programa deve imprimir na saída o resultado da divisão da soma dos valores positivos que estão em posições pares pela 
soma dos valores
negativos que estão nas posições ímpares. Cuidado com divisões por zero.

Exemplo de entrada 1
4
-2.0 -7.0 7.0 2.0
Saída esperada 1:
-1.00

Exemplo de entrada 2
3
1 2 3
Saída esperada 2:
divisao por zero

Exemplo de entrada 3
0
Saída esperada 3:
vetor vazio
*)
program vetores1;
const
    INI = 1;
    MAX = 200;
type
    tpvetor = array [INI..MAX] of real;
var
    v1 : tpvetor;
    tam : integer;
     
procedure le_vetor (var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i:= INI to tam do
        read(v[i]);
end;

procedure imprime_resultado(num, den : real);
begin
    if den <> 0 then
        write(num/den:0:2)
    else
        write('divisao por zero');
end;

procedure calcula_div (var v : tpvetor; tam : integer);
var
    a, b : integer; //variaveis pouco claras
    num, den : real;
begin
    a := 2; b := 1; num := 0; den := 0;                              //talvez mais comparações
    while a <= tam do       //poderia ter usado so um for para substituir os dois while (testar se é par ou impar antes)~
    begin                   // uma so variavel
        if v[a] > 0 then
            num := num + v[a];
        a := a + 2;
    end;
    while b <= tam do
    begin
        if v[b] < 0 then
            den := den + v[b];
        b := b + 2;
    end;
    imprime_resultado(num, den);
end;

begin
    read(tam);
    if tam > 0 then
    begin
        le_vetor(v1, tam);
        calcula_div(v1, tam);
    end
    else
        write('vetor vazio');
end.