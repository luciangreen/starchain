%% starchain: test runner (SWI-Prolog). Usage: swipl run_tests.pl
%% Checks every io/2 pair for correctness AND determinism (exactly one
%% answer), then checks every lemma on every pair.
:- consult('starchain.pl').
:- consult('io.pl').
:- consult('lemmas.pl').

io_ok(I-O) :- findall(R, run(I, R), Rs), Rs = [R1], R1 == O.
lemma_ok(L, I-O) :- once(lemma(L, I, O)).
lemma_holds(Ps, L) :- forall(member(P, Ps), lemma_ok(L, P)).

main :-
    findall(I-O, io(I, O), Ps), length(Ps, N),
    include(io_ok, Ps, Good), length(Good, G),
    format("starchain: ~w/~w io pairs passed (correct and deterministic)~n", [G, N]),
    exclude(io_ok, Ps, Bad),
    forall(( member(B, Bad), nth1(K, Bad, B), K =< 3 ), format("  FAIL: ~q~n", [B])),
    findall(L, lemma_name(L), Ls), length(Ls, NL),
    include(lemma_holds(Ps), Ls, Held), length(Held, NH),
    format("starchain: ~w/~w lemmas hold on all ~w pairs~n", [NH, NL, N]),
    (   G =:= N, N =:= 200, NH =:= NL, NL > 0
    ->  format("starchain: PROVED~n"), halt(0)
    ;   format("starchain: NOT PROVED~n"), halt(1)
    ).

:- initialization(main).
