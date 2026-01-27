program exercicio029;
var
    i, a, b, c : integer;
begin
    read(i, a, b, c);
    if i = 1 then
        begin
            if a > b then
                begin
                    if b > c then
                        write(c,' ',b,' ',a)
                    else if a > c then
                        write(b,' ',c,' ',a)
                    else
                        write(b,' ',a,' ',c)
                end
            else if c > b then
                write(a,' ',b,' ',c)
            else if a > c then
                write(c,' ',a,' ',b)
            else
                write(a,' ',c,' ',b)
        end
    else if i = 2 then
        begin
            if a > b then
                begin
                    if b > c then
                        write(a,' ',b,' ',c)
                    else if a > c then
                        write(a,' ',c,' ',b)
                    else
                        write(c,' ',a,' ',b)
                end
            else if c > b then
                write(c,' ',b,' ',a)
            else if a > c then
                write(b,' ',a,' ',c)
            else
                write(b,' ',c,' ',a)
        end
    else if i = 3 then
        begin
            if (a > b) and (a > c) then
                write(b,' ',a,' ',c)
            else if (c > a) and (c > b) then
                write(a,' ',c,' ',b)
            else if (b > a) and (b > c) then
                write(a,' ',b,' ',c)
        end
end.