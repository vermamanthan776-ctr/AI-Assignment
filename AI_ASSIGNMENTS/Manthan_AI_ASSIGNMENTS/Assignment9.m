clc; clear;
% Graph with path costs
graph.A = {'B',1;'C',2};
graph.B = {'D',1;'E',2};
graph.C = {'E',2};
graph.D = {'G',3};
graph.E = {'G',2};
graph.G =  {};
% Heuristic Values
h.A = 6 ; h.B = 4; h.C = 5;
h.D = 2 ; h.E = 3 ; h.G = 0;
start = 'A';
goal = 'G';
open = {start};
gCost = containers.Map;
parent = containers.Map;
gCost(start) = 0;
parent(start) = '';
disp("A* Search Node Expansion : ")
while ~isempty(open)
    %Compute f(n) = g(n) + h(n)
    fvals = cellfun(@(x) gCost(x) + h.(x),open);
    [~,idx] = min(fvals);
    current = open{idx};
    open(idx) = [];
    fprintf("Expamding Node %s : g=%d , h=%d , f=%d\n",...
        current,gCost(current),h.(current),gCost(current)+h.(current));
    if strcmp(current,goal)
        disp("Goal Reached!")
        break;
    end

    neighbors = graph.(current);
    for i = 1:size(neighbors,1)
        child = neighbors{i,1};
        cost = neighbors{i,2};
        newG = gCost(current) + cost;

        if ~isKey(gCost,child) || newG < gCost(child)
            gCost(child) = newG;
            parent(child) = current;
            open{end+1} = child;
        end
    end
end
%Display optimal path
disp("Optimal Path from Start to Goal : ")
path = {};
s = goal;
while ~isempty(s)
    path{end+1} = s;
    s = parent(s);
end
for i = length(path):-1:1
    disp(path{i})
end
