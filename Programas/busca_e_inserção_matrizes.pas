program busca_e_insercao_matrizes;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
    tpmatriz = array [INI..MAX, INI..MAX] of integer;
var
    m, n : integer;
    w1 : tpmatriz;

function busca(var w : tpmatriz; n, m, elemento : integer):boolean;
var
    i, j : integer;
    achou : boolean;
begin
    i := INI; achou := false;
    while (i <= n) and not achou then
    begin
        j := INI;
        while (j <= m) and not achou then
        begin
            if w[i,j] = elemento then
                achou := true;
            j := j + 1;
        end;
        i := i + 1;
    end;
    busca := achou;
end;

function busca_a_partir(var w : tpmatriz; n, m, i, j, elemento : integer) : boolean;
var
    k, l : integer;
    achou : boolean;
begin
    k := i; l := j + 1; achou := false;  //contadores recebem linha e coluna de inicio de procura
    while (k <= n) and not achou then    // ao invés de i, j, poderia ser linIni, colIni
    begin
        while (l <= m) and not achou then
        begin
            if w[k,l] = elemento then
                achou := true
            l := l + 1;
        end;
        k := k + 1; l := INI; //!
    end;
    busca := achou;
end;

procedure calcula_proxima_posicao(var proxLin, proxCol : integer; linAtual, colAtual, tamLin, tamCol : integer);
//não precisa passar matriz
//problemas de busca a partir
begin
    proxCol := colAtual + 1;
    if proxCol <= tamCol then
        proxLin := linAtual
    else
    begin
        proxLin := linAtual + 1;
        proxCol := INI;
    end;
end;

procedure insere_em_vetor(var v : tpvetor; tam, pos, elemento : integer);
var
    j : integer
begin
    for j := tam downto pos do //desloca vetor
        v[j+1] := v[j];
    v[pos] := elemento;
end;

procedure insercao_coluna(var m : tpmatriz; tamLin, pos : integer; var vCol : tpvetor; var tamCol : integer);
var
    i : integer
begin
    for i := INI to tamLin do
        insere_em_vetor(m[i], tamCol, pos, vCol[i]);
    tamCol := tamCol + 1; //!depois
end;

procedure copia_vetor(var vCopia, vOriginal: tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        vCopia[i] := vOriginal[i];
end;

procedure insercao_linha(var m : tpmatriz; var vLin : tpvetor; var tamLin : integer;tamCol, pos : integer);
var
    i : integer;
begin
    for i := tamLin downto pos do
        copia_vetor(m[i+1], m[i], tamCol);
    copia_vetor(m[pos], vLin, tamCol);
    tamLin := tamLin + 1;
end;

begin
    
end.