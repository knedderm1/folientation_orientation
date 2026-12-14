function [M] = neighbors(matrix, x, y)
% Find the indices of neighbors around the current position that have
% value = 1 meaning valid traversal
    a = matrix(x-1, y-1);
    b = matrix(x-1, y);
    c = matrix(x-1, y+1);
    d = matrix(x, y-1);
    e = 0; % Set self as 0 so it goes unused.
    f = matrix(x, y+1);
    g = matrix(x+1, y-1);
    h = matrix(x+1, y);
    i = matrix(x+1, y+1);
    
    M = [a b c; d e f; g h i];
    
    [row,col] = find(M==1);

    M = [row, col] - [2 2]; % represent everything in terms of -1,-1 or +1, +1
end
