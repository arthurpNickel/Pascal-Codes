program mega_sena;
const
type
var

//só o programa principal

begin
    //procedure ler
    inicializar_conjunto(sorteio);
    for i := 1 to 6 do //to tam_aposta
    begin
        read(num);
        inserir_conjunto(num, sorteio); //inserir em c
    end;
    //--------------

    read(n);
    for i := 1 to n do
    begin
        read(m);
        //procedure ler
        inicializa_conjunto(aposta);
        for i := 1 to m do
        begin
            read(num);
            inserir_conjunto(num, aposta);
        end;
        //----------------

        acertos := cardinalidade(interseccao(aposta, sorteio)); //ta separado no slide
        if acertos = 6 then
            writeln('megassena')
        else if acertos = 5 then
            writeln('quina')
        else if acertos = 4 then
            writeln('quadra')
        else
            writeln('nada');
        //esqueci de imprimir vencedor: "i"
    end;
end.