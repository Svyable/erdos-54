# Erdős Problem 54: a Ramsey 2-complete set with O((log N)^2) elements up to N

**Label: unconditional classical formalization (port) — not novel mathematics,
not statement-only, not conditional, not a reduction.**

A set A of positive integers is Ramsey 2-complete if, for every 2-colouring of A, every large enough integer is a sum of distinct elements of A of one colour. Erdős Problem 54 asks how slowly the counting function of such a set can grow; Conlon, Fox and Pham proved that O((log N)^2) is possible. This project contains a Lean proof of that bound. The Lean proof is Boris Alexeev's formalisation from his lean-proofs repository, ported without mathematical change to a current Lean and Mathlib.

## Scope

Formalized: there is a set A of positive integers that is Ramsey 2-complete and has at most C (log N)^2 elements in {1, ..., N} for all large N, as Erdos54.erdos_54. Not formalized: the matching lower bound (see Erdős Problem 55).

The registered theorem is `Erdos54.erdos_54` (see `comparator.json`).
`Challenge.lean` is the statement and its definitions verbatim from Boris
Alexeev's [plby/lean-proofs](https://github.com/plby/lean-proofs) formalisation
at commit `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`, with the proof replaced
by `sorry` as the Palomar comparator layout requires; `Solution/` is the port
of that proof to Lean/Mathlib `v4.35.0-rc2`, with every build change listed in
`PORT-CHANGES.md`. No statement and no definition was changed in the port.

Note: `google-deepmind/formal-conjectures` has no
`FormalConjectures/ErdosProblems/54.lean` file (checked against upstream
`main`, December 2026), so there is no formal-conjectures statement to
byte-match; the statement here is Alexeev's, for
[Erdős Problem 54](https://www.erdosproblems.com/54).

Attribution and provenance are recorded in `formalization.yaml`: the Lean
proof is Boris Alexeev's (AI-generated, as recorded there), the underlying
mathematics is the cited literature result, and this repository is only the
port and packaging. License: Apache-2.0 (see `LICENSE`).

## Verify

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build Solution
```

CI (`.github/workflows/ci.yml`) builds `Solution` and audits
`#print axioms Erdos54.erdos_54`, requiring only the standard axioms
`propext`, `Classical.choice`, `Quot.sound` and no `sorry`.
