# Proof: starchain

## Specification

`run(chain(L, Ops), R)`: R is the result of applying each op in Ops, left to right, to the list L: `rev` reverses, `dup` duplicates each element in place, `inc` adds 1 to each element, `sum` replaces the list with `[Sum]`, `take(N)` keeps the first N elements, and `drop(N)` removes the first N elements.

## Proof

**Termination.** `foldl/4` recurses on Ops, which gets shorter each step. `dup/2` recurses on the input list. `take/3` and `drop/3` recurse on the list and decrement N; their cut clauses stop when N = 0 or the list is empty.

**Correctness.** Each `apply_op/3` clause meets its op's specification. This is shown by structural induction on L. For `dup`: `dup([],[])` is the base case, and the step case puts `H,H` in front of the induction hypothesis's result. For `take`: either N = 0, or the list is empty, or the head is kept and the result is `take(N-1)` of the tail. `drop` is the same, dropping the head instead. Since foldl threads the accumulator left to right, induction on Ops gives the full specification.

**Determinism.** The ops' head patterns are mutually exclusive. The cuts in take/drop commit to the base cases. So every call has at most one solution.

## Lemmas (machine-checked on all 200 pairs)

- `length_abstraction`
- `rev_inc_sum`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
