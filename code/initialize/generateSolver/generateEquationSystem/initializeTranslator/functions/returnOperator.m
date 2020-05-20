function out = returnOperator(A, B, opStr)
    % Returns operator acting on A and B
    
    switch opStr
        case '+'
            out = A + B;
        case '-'
            out = A - B;
        case '*'
            out = A.*B;
        case '/'
            out = A./B;
        otherwise
            error(['Unknown operator ' opStr])
    end
end
