//nomes ruins de variáveis
(*
Escreva um programa que leia 2 matrizes (m1, m2) de dimensões n1xm1 e n2xm2, respectivamente, onde n2<=n1 e m2<=m1.
O programa deve determinar se existe uma submatriz em m1 que seja igual a m2.  Em caso afirmativo, o programa deve 
escrever a posição do elemento superior esquerdo da matriz m1 a partir do qual a matriz m2 foi encontrada.  
Se a submatriz não foi encontrada, o programa deve escrever 'nao existe'.

Exemplo de entrada:
5 4
     1 2 3 4 
     5 6 7 8
     3 3 3 3
     4 4 4 4
     1 1 1 1
3 2 
        6 7
        3 3
        4 4

Saída: 2 2 
*)
program busca_submatriz;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
    tpmatriz = array [INI..MAX, INI..MAX] of integer;
var
    linCanto, colCanto, m1, n1, m2, n2 : integer; 
    w1, w2 : tpmatriz;
    achou : boolean;

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := INI to k do
        for j := INI to l do
            read(w[i,j]);
end;

function compara_matrizes(var wA, wB : tpmatriz; i, j, m2, n2 : integer):boolean;
var
    a, b, c, d : integer;   //!var de deslocamento de matrizes
    flag : boolean;
begin
    a := i; c := INI; flag := true;
    while (a <= m2) and flag do
    begin
        b := j; d := INI;
        while (b <= n2) and flag do
        begin
            if wA[a,b] <> wB[c,d] then
                flag := false;
            b := b + 1; d := d + 1;
        end;
        a := a + 1; c := c + 1;
    end;
    compara_matrizes := flag;
end;

begin
    read(m1, n1);
    le_matriz(w1, m1, n1);
    read(m2, n2);
    le_matriz(w2, m2, n2);
    linCanto := INI; achou := false;
    while (linCanto <= m1-m2+1) and not achou do
    begin
        colCanto := INI;
        while (colCanto <= n1-n2+1) and not achou do   //seta canto superior esquerdo
        begin
            achou := compara_matrizes(w1, w2, linCanto, colCanto, m2, n2);
            colCanto := colCanto + 1;
        end;
        linCanto := linCanto + 1;
    end;
    if achou then
        writeln(linCanto-1, colCanto-1)
    else
        writeln('nao existe');
end.