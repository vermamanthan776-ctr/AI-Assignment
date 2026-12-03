clc;
clear;
f = @(x)-(x-3)^2+10;
x = 0;
step = 1;
while true
    fx = f(x);
    left = f(x-1);
    right = f(x+1);
    fprintf("Step %d : Current x = %d , f(x) = %.2f\n",step,x,fx);
    if left > fx
        x = x - 1;
        disp("Moving to Left Neighbour");
    elseif right > fx
        x = x + 1;
        disp("Moving to Right Neighbour");
    else
        disp("No Better Neighbour Found");
        disp("Local Optimum Reached");
        break
    end
    step = step + 1;
end
fprintf("\nFinal State : x = %d,f(x) = %.2f\n",x,f(x));