function [l, r] = labels(strike)
% Used to determine the labels for rose diagrams.
% The rose is a vertial cross-sect, so 90 and 270 are compass
% directions. If strike is 90, we know that right is E. Based on strike,
% determines L and R
    if strike < 30
        r = "N";
        l = "S";
    
    elseif strike < 60
        r = "NE";
        l = "SW";

    elseif strike < 120
        r = 'E';
        l = "W";
    elseif strike < 150
        r = "SE";
        l = "NW";
    elseif strike < 210
        r = "S";
        l = "N";
    elseif strike < 240
        r = "SW";
        l = "NE";
    elseif strike < 300
        r = "W";
        l = "E";
    elseif strike < 330
        r = "NW";
        l = "SE";
    else
        r = "N";
        l = "S";
    end
end