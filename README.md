# starchain

Starlog-style method chains over lists

Applies a Starlog-style method chain (rev, dup, inc, sum, take(N), drop(N)) to a list, left to right, like `L.rev.dup.take(3)`.

Based on: Starlog (starlog), prologshell

## Usage

```prolog
?- consult('starchain.pl').

?- run(chain([],[]), Out).
Out = [].

?- run(chain([1,2,3],[rev]), Out).
Out = [3,2,1].

?- run(chain([1,2],[dup,dup]), Out).
Out = [1,1,1,1,2,2,2,2].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `starchain.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
