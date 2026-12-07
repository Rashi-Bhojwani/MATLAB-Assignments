
clc;
clear;

% Initial and Goal States
start = 1;
goal = 10;

Q = start;
visited = start;
parent = containers.Map('KeyType', 'char', 'ValueType', 'char');

parent(num2str(start)) = '';

disp('BFS Traversal Order:');

% Breadth-First Search
while ~isempty(Q)

    s = Q(1);
    Q(1) = [];

    disp(s);

    if s == goal
        break;
    end

    % Generate Next States
    next = [s+1, s+2];

    for i = 1:2

        ns = next(i);

        if ns <= goal && ~ismember(ns, visited)

            visited = [visited, ns];

            parent(num2str(ns)) = num2str(s);

            Q = [Q, ns];

        end
    end
end

% Display Final Solution Path
disp('Final Solution Path:');

s = num2str(goal);
path = [];

while ~isempty(s)

    path = [str2double(s), path];

    s = parent(s);

end

disp(path');
