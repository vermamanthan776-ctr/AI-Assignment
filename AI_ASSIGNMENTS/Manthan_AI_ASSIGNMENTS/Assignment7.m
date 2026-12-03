clc;
clear;

%Evalution function 
f = @(x) -(x-3)^2 + 10;

% Inital state
current = 0;
step = 1;
while true
    %Current value
    current_value = f(current);
    %Generate neighbours 
    neighbours = [current-1 , current+1];
    values = [f(neighbours(1)), f(neighbours(2))];

    % Display Current State
    fprintf("Step %d\n",step);
    fprintf("Current State : x = %d , f(x) = %.2f\n",current,current_value);
    fprintf("Neighbour x = %d , f(x) = %.2f\n",neighbours(1),values(1));
    fprintf("Neighbour x = %d , f(x) = %.2f\n",neighbours(2),values(2));

    %Finf Best Neighbour
    [best_value,idx] = max(values);
    if best_value > current_value
        current = neighbours(idx);
        disp("Moving to the BEST Neighbour (Steepest Ascent)")
    else
        disp("No Better Neighbour Found")
        disp("Local OptimumReached")
        break;
    end
    step = step + 1;
end
fprintf("\nFinal State : x = %d , f(x) = %.2f\n",current,f(current));