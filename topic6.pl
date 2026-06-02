% Search Space Definition
successor(a, b). %start of tree
successor(a, d).
successor(a, f).
successor(b, c). %2 level 
successor(b, j).
successor(d, e).
successor(d, k).
successor(f, g).
successor(f, l).
successor(c, goal).  %3 level      
successor(e, goal).        
successor(g, h).
successor(g, m).
successor(j, x).           
successor(k, y).           
successor(l, z). 
successor(h, goal).    %4 level    
successor(m, n).
successor(n, goal).  

% Goal state
goal(goal).

% -Depth First Search Implementation / finds a path from Start to a goal state

solve(Start, Path) :-
    dfs(Start, [Start], RevPath),
    reverse(RevPath, Path).

% dfs recursively explores successors
dfs(State, Path, Path) :-
    goal(State).
% Expand successors, avoid visited nodes
dfs(State, Visited, Path) :-
    successor(State, Next),
    \+ member(Next, Visited),
    dfs(Next, [Next|Visited], Path).
