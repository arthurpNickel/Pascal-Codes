//tinha esquecido da condição de não passar das bordas da direita e de baixa
//Evitar acesso para fora dos limites da matriz
//tinha errado agrupamento de parenteses
{*
Um jogo de palavras cruzadas pode ser representado por uma matriz A(n × m) onde cada posição da matriz corresponde a um 
quadrado do jogo, sendo que 0 indica um quadrado em branco e -1 indica um quadrado preto. Colocar as numerações de início 
de palavras horizontais e/ou verticais nos quadrados correspondentes (substituindo os zeros), considerando que uma palavra
 deve ter pelo menos duas letras.

PS: A imagem abaixo representa visualmente a matriz de entrada do exemplo. As palavras sempre são adicionadas da esquerda 
para a direita (Horizontal) ou de cima para baixo (Vertical).


Exemplo de entrada:
5 8
0 -1 0 -1 -1 0 -1 0
0 0 0 0 -1 0 0 0
0 0 -1 -1 0 0 -1 0
-1 0 0 0 0 -1 0 0
0 0 -1 0 0 0 -1 -1

Saída esperada para a entrada anterior:
1 -1 2 -1 -1 3 -1 4
5 6 0 0 -1 7 0 0
8 0 -1 -1 9 0 -1 0
-1 10 0 11 0 -1 12 0
13 0 -1 14 0 0 -1 -1
*}

program palavras_cruzadas;
const
    INI = 1;
    MAX = 100;
type
    tpmatriz = array [INI..MAX,INI..MAX] of integer;
var
    m1 : tpmatriz;
    n, m, i, j, cont : integer;

procedure le_matriz(var m : tpmatriz; tamLin, tamCol : integer);
var
    a, b : integer;
begin
    for a := INI to tamLin do
        for b := INI to tamCol do
            read(m[a,b]);
end;

function eh_inicio(var m : tpmatriz; a, b, tamLin, tamCol : integer): boolean;
begin  //!
    eh_inicio := false;
    if ((b < tamCol) and ((m[a,b-1] = -1) or (b = 1)) and (m[a,b+1] <> -1)) then //verifica horizontal
        eh_inicio := true
    else if ((a < tamLin) and ((m[a-1,b] = -1) or (a = 1)) and (m[a+1,b] <> -1)) then //verifica vertical
        eh_inicio := true
end;

procedure imprime_matriz(var m : tpmatriz; tamLin, tamCol : integer);
var
    a, b : integer;
begin
    for a := INI to tamLin do
    begin
        for b := INI to tamCol do
            write(m[a,b],' '); //farmaalg pede desse jeito
        writeln;
    end;
end;

begin
    read(n,m);
    le_matriz(m1, n, m);
    cont := 1;
    for i := INI to n do  //seria melhor se tivesse uma procedure "marca_inicios" para encapsular isso
        for j := INI to m do
        begin
            if (m1[i,j] <> -1) and eh_inicio(m1, i, j, n, m) then
            begin
                m1[i,j] := cont;
                cont := cont + 1;
            end;
        end;
    imprime_matriz(m1, n, m);
end.