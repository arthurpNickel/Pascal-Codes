(*
Um vetor real X com n elementos é apresentado como resultado de um sistema de equações lineares Ax = B cujos coeficientes 
são representados em uma matriz real A(m×n) e os lados direitos das equações (os resultados de cada equação) em um vetor 
real B de m elementos. Criar um programa em Free Pascal que verifique se o vetor X é realmente solução do sistema dado, 
imprimindo "sim" caso o vetor informado seja solução do sistema de equações, ou imprimindo "não" caso contrário.

Dica: Comparações entre números reais pode ser um problema dependendo da arquitetura da máquina a ser utilizada. 
Para solucionar este problema um método a ser utilizado é a comparação por margem de erro.

PS: O sistema apresentado no exemplo de entrada é representado pela seguinte equação.

Exemplo de entrada:
3 3 #tamanho da matriz
1 3 2 #resultado informado
2 1 -3 #Matriz
-1 3 2
3 1 -3
-1 12 0 #lado direito

Saída esperada:
sim
*)
program equacoes_lineares;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of real;
    tpmatriz = array [INI..MAX, INI..MAX] of real;
var
    i, m, n : integer;
    somaLE : real;
    w1 : tpmatriz;
    eh_solucao : boolean;
    vRes, vLD : tpvetor;

procedure le_vetor(var v : tpvetor; tam : integer);
var
    ind : integer;
begin
    for ind := INI to tam do
        read(v[ind]);
end;

procedure le_matriz(var w : tpmatriz; tamLin, tamCol : integer);
var
    k, l : integer;
begin
    for k := INI to tamLin do
        for l := INI to tamCol do
            read(w[k, l]);
end;

function calcula_equacao(var m : tpmatriz; var v : tpvetor; i, tam : integer): real;
var
    j : integer;
    soma : real;
begin
    soma := 0;
    for j := INI to tam do
        soma := soma + m[i,j]*v[j];  //poderia ter enviado só a linha da matriz : tpvetor
    calcula_equacao := soma;
end;

function verifica_equacao(var v : tpvetor; soma : real; i : integer):boolean;
begin
    verifica_equacao := false;
    if (soma < v[i] + 0.01) and (soma > v[i] - 0.01) then  //melhor seria: "soma - v[i] < abs(0.01)"
        verifica_equacao := true;                          //poderia ser uma atribuição direta
end;

begin
    read(m, n);
    le_vetor(vRes, n);
    le_matriz(w1, m, n);
    le_vetor(vLD, m);
    i := INI; eh_solucao := true;
    while (i <= m) and eh_solucao do
    begin
        somaLE := calcula_equacao(w1, vRes, i, n);
        eh_solucao := verifica_equacao(vLD, somaLE, i);
        i := i + 1;
    end;
    if eh_solucao then
        writeln('sim')
    else   
        writeln('nao');
end.