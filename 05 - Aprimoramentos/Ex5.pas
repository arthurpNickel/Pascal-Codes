program exercicio8;
var
    cont, s, n1, n2 : integer;
begin
    read(n2);
    cont := 1; s := n2; n1 := 1;
    while (n1*2 <> n2) and (n1 <> n2*2) do
    begin
        n1 := n2;
        cont := cont + 1;
        read(n2);
        s := s + n2;
    end;
    write(cont, ' ', s, ' ', n1, ' ', n2);
end.
(*Não está totalmente generalista -> n1 (meio que forço o primeiro teste dar certo)*)
