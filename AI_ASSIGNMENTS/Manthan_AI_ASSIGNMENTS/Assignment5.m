clc;
clear;
start='CBA';
goal='ABC';
open = {start};            %open List
parent = containers.Map;   %Stores the Previous State
action = containers.Map;   %Stores which operation was performed
parent(start) = '';
step = 1;
while ~isempty(open)                  % Continue until open List Becomes Empty
    %calculate heuristic for every state in Open List
    h = cellfun(@(x) sum(x ~= goal),open);
    [~,idx] = min(h);                 % ~ ignores the actual minimum value
                                      % idx stores the positions of minimum
                                      % heuristics
    s = open{idx};                    % Select the Best State
    open(idx) = [];                   % Remove selected state from Open List

    % Display Current state and its heuristic value
    fprintf("Step %d: Current State = %s, Heuristic = %d\n",...
        step,s,sum(s ~= goal));
    step = step + 1;                  %Increase Step Counter
    if strcmp(s,goal)
        disp("Goal State Reached")
        break;
    end
    for i = 1:length(s)-1             % Checks the adjacent positions that can be Swapped
        ns = s;                       % Create a copy of Current State
        % Swap adjacent letters
        ns([i i+1]) = ns([i+1 i]);
        if ~isKey(parent,ns)          % Check Whether the state already exists
            parent(ns) = s;           % Store the Previous State
            action(ns) = sprintf("Swap %c and %c", ...
                s(i),s(i+1));         % Store the Action
            open{end+1} = ns;         % Add New State to Open List
        end
    end
end
