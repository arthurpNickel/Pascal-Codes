(* 
buscaSubMatriz.pas
Escreva um programa que leia 2 matrizes (m1, m2) de dimensões n1xm1 e n2xm2, respectivamente, onde n2<=n1 e m2<=m1.
O programa deve deterINIar se existe uma submatriz em m1 que seja igual a m2.  Em caso afirmativo, o programa deve 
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
(* 
buscaSubMatriz.pas
Escreva um programa que leia 2 matrizes (m1, m2) de dimensões n1xm1 e n2xm2, respectivamente, onde n2<=n1 e m2<=m1.
O programa deve deterINIar se existe uma submatriz em m1 que seja igual a m2.  Em caso afirmativo, o programa deve 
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
program busca_submatriz2;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
    tpmatriz = array [INI..MAX, INI..MAX] of integer;
var
    l1, l2, c1, c2, i, j, linCanto, colCanto : integer;
    achou : boolean;
    m1, m2 : tpmatriz;

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    a, b : integer;
begin
    for a := INI to k do
        for b := INI to l do
            read(w[a,b]);
end;

function achou_submatriz(var mA, mB : tpmatriz; i, j, tamLin, tamCol : integer): boolean;
var
    a2, b2 : integer;
    achou_diferente : boolean;
begin
    achou_diferente := false; a2 := INI;
    while (a2 <= tamLin) and not achou_diferente do
    begin
        b2 := INI;
        while (b2 <= tamCol) and not achou_diferente do
        begin
            if mA[i + a2 - 1, j + b2 - 1] <> mB[a2, b2] then //!percorrimento da matriz principal
                achou_diferente := true;
            b2 := b2 + 1;
        end;
        a2 := a2 + 1;
    end;
    achou_submatriz := not achou_diferente;
end;

begin
    read(l1, c1);
    le_matriz(m1, l1, c1);
    read(l2, c2);
    le_matriz(m2, l2, c2);
    achou := false;
    for i := INI to l1-l2+1 do   //!sem condição booleana
        for j := INI to c1-c2+1 do
            if achou_submatriz(m1, m2, i, j, l2, c2) then
            begin
                linCanto := i;
                colCanto := j;
                achou := true;
            end;
    if achou then
        writeln(linCanto,' ',colCanto)
    else
        writeln('nao existe');
end.