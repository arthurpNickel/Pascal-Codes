(*
Faça um programa que leia um número inteiro positivo n e em seguida leia uma sequência de n números inteiros quaisquer. 
Seu programa deve imprimir os números distintos (na mesma ordem relativa entre eles) e em seguida o número de vezes que 
cada um deles ocorre na mesma. Use ao máximo funções e procedimentos adequados. Dica: você pode usar vetores auxiliares 
para ajudar a verificar e nar as ocorrências.

Exemplo de entrada
5

3 1 2 2 3

Saída esperada:
a sequencia tem 3 numeros distintos: 3 1 2
3 ocorre 2 vezes
1 ocorre 1 vez
2 ocorre 2 vezes
*)
program vetores4;
const
    INI = 0;
    MAX = 200;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1, vaux1, vaux2 : tpvetor;
    tam, tamaux : integer;
     
procedure le_sequencia(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i:= 1 to tam do
        read(v[i]);
end;

procedure imprime_resultado(var v, vaux1, vaux2 : tpvetor; tam, tamaux : integer);
var
    i : integer;
begin
    write('a sequencia tem ', tamaux, ' numeros distintos: ' );
    for i:= 1 to tamaux do
        write(vaux2[i], ' ');
    writeln;
    for i:= 1 to tamaux do
    begin
        if vaux2[i] = 1 then
            write('1 ocorre ')
        else
            write(vaux2[i], ' ocorre ');
        if vaux1[i] = 1 then
            writeln('1 vez')
        else
            writeln(vaux1[i], ' vezes');
    end;
end;

procedure quant_num_distintos(var v, vaux1, vaux2 : tpvetor; var tam, tamaux : integer);
var
    i, n : integer;
    achou : boolean;
begin
    for i := 1 to tam do
    begin;
        achou := false; n := 1; vaux2[tamaux+1] := v[i];
        while not achou do                     //podia nao usar uma variavel boolean, só um ehile com condição de parada e contador
        begin
            if v[i] = vaux2[n] then
                achou := true
            else
                n := n + 1;
        end;
        if n = tamaux + 1 then
        begin
            tamaux := tamaux + 1;
            vaux1[tamaux] := 1;
        end
        else
            vaux1[n] := vaux1[n] + 1;
    end;
end;

begin
    read(tam);
    if tam > 0 then
    begin
        le_sequencia(v1, tam);                   //nao precisava-> so era preciso os dois vetores auxiliares
        tamaux := 0; vaux1[0] := 0; vaux2[0] := 0;
        quant_num_distintos(v1, vaux1, vaux2, tam, tamaux);
        imprime_resultado(v1, vaux1, vaux2, tam, tamaux);
    end
    else
        write('vetor vazio');
end.     

(*
for n := INI to tam do
    begin;
        achou := true; n := 0;
        while achou do
        begin
            n:= n + 1;
            if v[n] = v[n] then
                achou := false;
        end;
        if n < n then
            vaux1[n]:= vaux1[n]+1
        else
        begin
            tamaux := tamaux + 1;
            vaux1[tamaux] := 1;
            vaux2[tamaux] := v[n];
        end;
    end;*)