%% starchain - Starlog-style method chains over lists
%% Based on: Starlog (starlog), prologshell
%% Author: Lucian Green, with Claude (Opus 5.5)

run(chain(L, Ops), R) :- foldl(apply_op, Ops, L, R).

apply_op(rev, L, R) :- reverse(L, R).
apply_op(dup, L, R) :- dup(L, R).
apply_op(inc, L, R) :- maplist(inc1, L, R).
apply_op(sum, L, [S]) :- sum_list(L, S).
apply_op(take(N), L, R) :- take(N, L, R).
apply_op(drop(N), L, R) :- drop(N, L, R).

dup([], []).
dup([H|T], [H,H|R]) :- dup(T, R).

inc1(X, Y) :- Y is X + 1.

take(0, _, []) :- !.
take(_, [], []) :- !.
take(N, [H|T], [H|R]) :- N1 is N - 1, take(N1, T, R).

drop(0, L, L) :- !.
drop(_, [], []) :- !.
drop(N, [_|T], R) :- N1 is N - 1, drop(N1, T, R).
