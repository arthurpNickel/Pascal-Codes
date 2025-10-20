(*
Faça um programa que leia uma sequência de códigos de operação e valor, onde o código de operação é um inteiro com os seguintes valores:

0 (zero): fim
1 (um): inserção
2 (dois): remoção

O valor lido é um número real que deve ser inserido em um vetor (caso a operação seja 1), ou removido do vetor (caso a operação seja 2). As
inserções no vetor devem ser realizadas de forma que o vetor esteja sempre ordenado. O programa deve imprimir todos os vetores resultantes de cada operação e ao final deve imprimir o vetor resultante. Imprima os valores reais sempre com uma casa decimal. Caso o vetor esteja vazio, imprima a mensagem "vazio".

Detalhamento:

A quantidade máxima de valores que pode ser inserida é 200;

Se a quantidade máxima for ultrapassada o programa deve dar uma mensagem de erro (imprima a mensagem "erro");

Se for requisitada a remoção de um número não existente o programa deve dar uma mensagem de erro (imprima "erro");

Se o código de operação for inválido o programa deve continuar lendo um novo código até que ele seja 0 (zero), 1 (um) ou 2 (dois).

Use ao máximo funções e procedimentos apropriados.

Exemplo:

Entrada:
1

45.3
1

34.3
4

9

1

40.8
2

11.9
2

34.3
0

Saída:
45.3
34.3 45.3
34.3 40.8 45.3
erro
40.8 45.3
40.8 45.3
*)
program vetores6;
const
    INI = 0;
    MAX = 200;
type
    tpvetor = array [INI..MAX] of real;
var
    v1 : tpvetor;
    tam, cod : integer;
    n : real;

procedure imprime_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    if tam > 0 then
    begin
        for i := 1 to tam do
            write(v[i]:0:1,' ');
        writeln;
    end
    else
        writeln('vazio')
end;

function busca_linear(var v : tpvetor; tam : integer; n : real): integer;
var
    i : integer;
    naoachou : boolean;
begin
    i := 1; naoachou := true; v[tam+1]:= n;
    while naoachou do
    begin
        if v[i] = n then
            naoachou := false
        else
            i := i + 1;
    end;
    busca_linear := i

end;    

procedure insercao(var v : tpvetor; var tam : integer; var n : real);
var
    i : integer;
    naoachou : boolean;
begin
    if tam < MAX then
    begin
        read(n);
        i := tam; tam := tam + 1; naoachou := true; v[0] := n;
        while naoachou do
        begin
            if n >= v[i] then
                naoachou := false
            else
            begin
                v[i+1] := v[i];
                i := i-1;
            end;
        end;
        v[i+1] := n;
        imprime_vetor(v, tam);
    end
    else
        writeln('erro');
end;

procedure remocao(var v : tpvetor; var tam : integer; var n : real);
var
    irmv, i : integer;
begin
    read(n);
    irmv := busca_linear(v, tam, n);
    if irmv <= tam then
    begin
        tam := tam - 1;
        for i:= irmv to tam do
            v[i] := v[i+1];
        imprime_vetor(v, tam);
    end
    else
        writeln('erro');
end;

begin
    read(cod);
    tam := 0;
    while cod <> 0 do
    begin
        if cod = 1 then
            insercao(v1, tam, n);
        if cod = 2 then
            remocao(v1, tam, n);
        read(cod);
    end;
    imprime_vetor(v1, tam);
end. 