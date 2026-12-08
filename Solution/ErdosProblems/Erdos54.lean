/-
MODIFIED COPY. Original file: https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos54.lean
(Boris Alexeev's lean-proofs repository; Apache 2.0, see the header below).
Changes made for the Palomar registry, none of them mathematical: this notice; the `module` header,
`public import` and `@[expose] public section`; local module names renamed with the prefix `Solution.`;
build adaptations, if any, are listed in PORT-CHANGES.md at the repository root.
-/
/- leanprover/lean4:v4.33.0  mathlib v4.33.0 -/
/-
This is a Lean formalization of a solution to Erdős Problem 54.
https://www.erdosproblems.com/forum/thread/54

Informal authors:
- David Conlon
- Jacob Fox
- Huy Tuan Pham

Formal authors:
- Codex
- GPT-5.6 Sol

URLs:
- https://github.com/plby/lean-proofs/blob/main/ErdosProblems/Erdos54.md
-/

module

public import Solution.ErdosProblems.Erdos54.RobustBlock

@[expose] public section

/-!
# Erdős Problem 54

Conlon, Fox, and Pham proved that there is a Ramsey `2`-complete set of
positive integers whose counting function is `O((log N)^2)`.  This improves
the earlier cubic logarithmic upper bound of Burr and Erdős.

The definitions imported below use finite sets of a subtype, so every
monochromatic representation has distinct summands.  `RamseyTwoComplete`
has the original quantifier order: the eventual threshold may depend on the
colouring.
-/

namespace Erdos54

/-- The Conlon--Fox--Pham resolution of Erdős Problem 54: a positive Ramsey
`2`-complete set exists with eventual `O((log N)^2)` counting function. -/
theorem erdos_54 :
    ∃ A : Set ℕ,
      PositiveNatSet A ∧ RamseyTwoComplete A ∧ HasLogSquaredCountingBound A :=
  upperBound_of_robust_block_existence robust_blocks

end Erdos54

#print axioms Erdos54.erdos_54
