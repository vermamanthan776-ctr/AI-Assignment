clc;
clear;
start = 1;
goal = 10;
Q = start;                        %BFS Queue
visited = start;                  %visited States
parent = containers.Map;          %for Solution Path
parent(num2str(start)) = '';
disp("BFS Traversal Order : ")
while ~isempty(Q)
    s = Q(1);
    Q(1) = [];
    disp(s)
    if s == goal
        break
    end
    next = [s+1 s+2];
    for i = 1:2
        ns = next(i);
        if ns <= goal && ~ismember(ns,visited)
            visited = [visited ns];
            parent(num2str(ns)) = num2str(s);
            Q = [Q ns];
        end
    end
end

%print solution path
disp("Final Solution Path : ")
s = num2str(goal);
while ~isempty(s)
    disp(s)
    s = parent(s);
end
