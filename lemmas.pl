% Machine-checked lemmas for starchain: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(length_abstraction).
lemma_name(rev_inc_sum).

% abstract interpretation: the length of the result is predicted from the ops alone
lemma(length_abstraction, chain(L, Ops), Out) :-
    length(L, N0), foldl(len_op, Ops, N0, N), length(Out, N).
% a chain of only rev/inc is length-preserving and sum-shifted by len*incs
lemma(rev_inc_sum, chain(L, Ops), Out) :-
    (   forall(member(O, Ops), memberchk(O, [rev, inc]))
    ->  length(L, N), aggregate_all(count, member(inc, Ops), K),
        sum_list(L, S0), sum_list(Out, S), S =:= S0 + N*K
    ;   true ).

len_op(rev, N, N).
len_op(inc, N, N).
len_op(dup, N, M) :- M is 2*N.
len_op(sum, _, 1).
len_op(take(K), N, M) :- M is min(K, N).
len_op(drop(K), N, M) :- M is max(0, N-K).
