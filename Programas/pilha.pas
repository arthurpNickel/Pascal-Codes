program pilha_lista;
const
    MAX = 100;
type
    elemento = longint;
    pilha = record
        ini : longint;
        v : array [1..MAX] of elemento;
    end;
var
    n : elemento;
    lista : pilha;
    fechou : boolean;

(*---------------------TAD----------------------*)

procedure inicializa_pilha(var p : pilha);
begin
    p.ini := 0;
end;

function pilha_vazia(var p : pilha): boolean;
begin
    if p.ini = 0 then
        pilha_vazia := true
    else
        pilha_vazia := false;
end;
//seria melhor "pilha_vazia := p.ini"

procedure empilha (x : elemento; var p : pilha);
begin
    p.ini := p.ini + 1;
    p.v[p.ini] := x;
end;

function desempilha(var p : pilha): elemento;
begin
    desempilha := p.v[p.ini];
    p.ini := p.ini - 1;
end;

function topo(p : pilha): elemento;
begin
    topo := p.v[p.ini];
end;

(*---------------------TAD----------------------*)

begin
    read(n);
    inicializa_pilha(lista);
    fechou := true;
    while n <> 0 do //seria mais eficiente parar quando não fecha -> não dá erro de processamento
    begin
        if n > 0 then
            empilha(n, lista)
        //faltou verificar se pilha está vazia antes de desempilhar -> pode dar erro de acesso inválido
        //talvez add mais uma condição ou mais um else if (programa da prof)
        //talvez uma função "verifica_par"
        else if (n < 0) and (topo(lista) = abs(n)) then //prof desempilha em nova variavel e compara com ela(em caixa preta)
            desempilha(lista)                           //não precisava ter chamado pilha e desempilha -> menos eficiência
        else
            fechou := false;
        read(n);
    end;
    if fechou and pilha_vazia(lista) then
        writeln('SIM')
    else
        writeln('NAO');
end.