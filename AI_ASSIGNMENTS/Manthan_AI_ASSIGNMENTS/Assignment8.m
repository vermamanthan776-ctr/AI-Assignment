clc;
clear;

% Graph (Adjacency List )
graph.A = {'B','C'};      % A is connected to B and C we have created this graph in the form of list 
graph.B = {'D'};
graph.C = {'E'};
graph.D = {'G'};
graph.E = {'G'};
graph.G = {};             % G has no neighbour    

% Heuristic Values 

h.A = 6; h.B= 4; h.C=5;  
h.D = 2; h.E = 3; h.G= 0;

start= 'A';
goal = 'G';

open = {start};
parent = containers.Map;
parent(start) = '';

disp("Best First Search Traversal :")

while ~isempty(open)

    %Select node with minimum heuristic 
    hvals = cellfun(@(x) h.(x) , open); %Get Heuristic values of open list nodes
    [~,idx] = min(hvals);               %Find the position of minimum heuristic value
    current = open{idx};                %Selects the best node
    open(idx)  = [];                    %Remove Selected node from open List

    disp(["Expanding Node : " current]);

    if strcmp(current , goal)
        break;
    end

    % Expand Neighbours
    for i = 1:length(graph.(current))  %Visit all neighbours    
        child = graph.(current){i};    %get the nieghbours node

        if ~isKey(parent,child)         %check wheather node is already discovered
            parent(child) =current;     %Store its parent node 
            open{end+1} = child;        %Add child to open List
        end
    end
end

disp("Final Path from Start to Goal :")

path = {};                      % Create an empty cell array for storing the path 
s = goal;
while ~isempty(s)                  % eContinue until the start node is reached
    path{end+1} =s;                % Store the current node in the path
    s = parent(s);                 % Move to the Parent Node
end

path = fliplr(path);                % Reverse path to get start to goal order
disp(path)                          % Display the final path