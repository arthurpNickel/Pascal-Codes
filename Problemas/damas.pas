//solução cara -> mais barata: peças de tabuleiro atreladas a um só registro, que classifica elas em ações (tipo string)
//3 vetores-> 1 só
(*
Uma matriz D(8 × 8) pode representar a posiçao atual de um jogo de damas, sendo que 0 indica uma casa vazia, 1 indica 
uma casa ocupada por uma peça branca e -1 indica uma casa ocupada por uma peça preta. Supondo que as peças pretas estão 
se movendo no sentido crescente das linhas da matriz D, determinar as posições das peças pretas que:

• podem tomar peças brancas;
• podem mover-se sem tomar peças brancas;
• não podem se mover.

A prioridade na ação é sempre tomar uma peça, ou seja, em uma situação na qual uma peça preta possa tanto "mover" quanto 
"tomar", esta peça é marcada como "tomar". Cada peça só pode ser marcada com uma ação.

Para este exercício, considere que as peças pretas nunca estarão na última lin do jogo (dama). Caso não ocorra peça para 
algum dos movimentos possíveis exibir o valor 0 (zero) ao invés da posição.

Exemplo de Entrada 1:
-1 0 -1 0 -1 0 -1 0
0 -1 0 -1 0 -1 0 -1
-1 0 -1 0 -1 0 -1 0
0 0 0 0 0 0 0 0
0 0 0 0 0 0 0 0
0 1 0 1 0 1 0 1
1 0 1 0 1 0 1 0
0 1 0 1 0 1 0 1

Saída esperada para a entrada acima:
tomar: 0
mover: 3-1 3-3 3-5 3-7
ficar: 1-1 1-3 1-5 1-7 2-2 2-4 2-6 2-8

Exemplo de Entrada 2:
-1 0 -1 0 -1 0 -1 0
0 -1 0 -1 0 -1 0 -1
0 0 -1 0 -1 0 -1 0
0 -1 0 0 0 0 0 0
0 0 1 0 0 0 0 0
0 1 0 0 0 1 0 1
1 0 1 0 1 0 1 0
0 1 0 1 0 1 0 1

Saída esperada para a entrada acima:
tomar: 4-2
mover: 2-2 3-3 3-5 3-7
ficar: 1-1 1-3 1-5 1-7 2-4 2-6 2-8
*)

program damas;
const
    INI = 1;
    MAX = 100;
    //poderia ter feito uma constante do tam do tabuleiro, que é 8
type
    tpmatriz = array [INI..MAX, INI..MAX] of integer;
    posicao_peca = record
        lin, col : integer;
        end;
    acao = array [INI..MAX] of posicao_peca;

var
    tamTomar, tamMover, tamFicar, i, j : integer;
    tab : tpmatriz;
    tomar, mover, ficar : acao;

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := INI to k do
        for j := INI to l do
            read(w[i,j]);
end;

function eh_permitido(a, b : integer):boolean;
begin
    if (a >= 1) and (a <= 8) and (b >= 1) and (b <= 8) then
        eh_permitido := true
    else
        eh_permitido := false;
end;

function pode_tomar(var tab : tpmatriz; i, j : integer):boolean;
begin
    pode_tomar := false;  //evitar erro de acesso a memória
    if eh_permitido(i+1, j+1) and eh_permitido(i+2, j+2) and (tab[i+1,j+1] = 1) and (tab[i+2,j+2] = 0) then 
        pode_tomar := true
    else if eh_permitido(i+1, j-1) and eh_permitido(i+2, j-2) and (tab[i+1,j-1] = 1) and (tab[i+2,j-2] = 0) then
        pode_tomar := true;
end;

function pode_mover(var tab : tpmatriz; i, j : integer):boolean;
begin
    pode_mover := false;
    if eh_permitido(i+1, j+1) and (tab[i+1,j+1] = 0) then
        pode_mover := true
    else if eh_permitido(i+1, j-1) and (tab[i+1,j-1] = 0) then
        pode_mover := true;
end;

procedure classificar_peca(var tomar, mover, ficar : acao; var tamTomar, tamMover, tamFicar : integer; i, j : integer);
begin
    if pode_tomar(tab, i, j) then
    begin
        tamTomar := tamTomar + 1;
        tomar[tamTomar].lin := i;
        tomar[tamTomar].col := j;
    end
    else if pode_mover(tab, i, j) then
    begin
        tamMover := tamMover + 1;
        mover[tamMover].lin := i;
        mover[tamMover].col := j;
    end
    else
    begin
        tamFicar := tamFicar + 1;
        ficar[tamFicar].lin := i;
        ficar[tamFicar].col := j;
    end
end;

procedure imprime_classificacoes(var tomar, mover, ficar : acao; tamTomar, tamMover, tamFicar : integer);
var
    a : integer;
begin
    write('tomar: ');
    if tamTomar = 0 then
        write(0)
    else
        for a := 1 to tamTomar do
            write(tomar[a].lin, '-', tomar[a].col, ' ');
    writeln;
    write('mover: ');
    if tamMover = 0 then
        write(0)
    else
        for a := 1 to tamMover do
            write(mover[a].lin, '-', mover[a].col, ' ');
    writeln;
    write('ficar: ');
    for a := 1 to tamFicar do
        write(ficar[a].lin, '-', ficar[a].col, ' ');
    writeln;
end;

begin
    le_matriz(tab, 8, 8);
    tamTomar := 0; tamMover := 0; tamFicar := 0;
    for i := INI to 7 do
        for j := INI to 8 do
        begin
            if tab[i,j] = -1 then
                classificar_peca(tomar, mover, ficar, tamTomar, tamMover, tamFicar, i, j);
        end;
    imprime_classificacoes(tomar, mover, ficar, tamTomar, tamMover, tamFicar);
end.