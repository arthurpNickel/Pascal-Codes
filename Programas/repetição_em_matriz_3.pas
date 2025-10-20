//Fazer de novo mas agora com função "calcula próxima posição"
(*
Faça um programa em Free Pascal que leia dois inteiros positivos m e n, sendo 1 ≤ m, n ≤ 100, e uma matriz A m×n . 
O programa deve imprimir “sim” se há elementos repetidos na matriz A, caso contrário deve imprimir “nao”.
Nos casos de teste cada elemento x da matriz A é definido por 1 ≤ x ≤ 1000.

PS: Seu programa deve encerrar a execução assim que descobrir se a propriedade definida foi atendida ou não.

Exemplo de entrada 1:

3 3
1 2 3
4 5 6
7 8 9

Saída esperada para o exemplo acima:
nao

Exemplo de entrada 2:

3 4
1 2 3 4
4 5 6 7
7 8 9 10

Saída esperada para o exemplo acima:
sim
*)
program repeticao_em_matriz;
const
    MAX = 1000;
    MIN = 1;
type
    tpmatriz = array[MIN..MAX,MIN..MAX] of integer;
var
    m, n, i, j, k, l : integer;
    w1 : tpmatriz;
    repetido : boolean;

procedure le_matriz(var w : tpmatriz; x, y : integer);
var
    a, b : integer;
begin
    for a := 1 to x do
        for b := 1 to n do
            read(w[a,b]);
end;

begin
    read(m, n);
    le_matriz(w1, m, n);
    i := MIN; repetido := false;
    while (i <= m) and not repetido do
    begin
        j := MIN;
        while (j <= n) and not repetido do
        begin
            k := i;
            while (k <= m) and not repetido do
            begin
                l := MIN; //TINHA ERRADO ESSA PORRINHAAAAAAAA
                while (l <= n) and not repetido do
                begin
                    if (w1[i,j] = w1[k, l]) and ((i <> k) or (j <> l)) then
                        repetido := true;
                    l := l + 1;
                end;
                k := k + 1;
            end;
            j := j + 1;
        end;
        i := i + 1;
    end;
    if repetido then
        writeln('sim')
    else
        writeln('nao');
end.