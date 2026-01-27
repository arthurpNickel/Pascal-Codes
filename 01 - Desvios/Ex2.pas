program exercicio022;
var
    x, y : integer;
begin
    read(x, y);
    if x <> 0 then
    begin
        if y > 0 then
        begin
            if x > 0 then
                write('1')
            else if x < 0 then
                write('2')
        end
        else if y < 0 then
        begin
            if x > 0 then
                write('4')
            else if x < 0 then
                write('3')
        end
        else
            write('X')
    end
    else if y = 0 then
        write('O')
    else
        write('Y');
end.
