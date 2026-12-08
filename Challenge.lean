/- Original license: Apache 2.0. Note: This file has been modified. -/
/-
EXCERPT, MODIFIED. Excerpts of
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos54/Core.lean
and
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos54.lean
(Boris Alexeev's lean-proofs repository, Apache 2.0): the definitions used by the statement of
`Erdos54.erdos_54` and that statement, verbatim, with their docstrings. Changes: everything else
is left out; the proof of the theorem is replaced by `sorry`; the `module` header, the import,
this notice and the module docstring below are new.
-/

module

public import Mathlib

/-!
# Erdős Problem 54: the statement

Erdős asked whether a Ramsey 2-complete set of positive integers can have counting function
`O((log N)^2)`. Conlon, Fox and Pham proved that one can.
-/

@[expose] public section

open scoped BigOperators
open Filter

namespace Erdos54

/-- A set of natural numbers all of whose elements are positive. -/
def PositiveNatSet (A : Set ℕ) : Prop :=
  ∀ a : ↑A, 0 < (a : ℕ)

/-- An `r`-coloring of `A`.  The coloring is defined on `A` itself, rather
than on an ambient set, exactly as in the mathematical definition. -/
abbrev Coloring (A : Set ℕ) (r : ℕ) := ↑A → Fin r

/-- `n` is the sum of a finite set of distinct, identically colored elements
of `A` under `color`. -/
def MonochromaticSum (A : Set ℕ) (r : ℕ) (color : Coloring A r) (n : ℕ) : Prop :=
  ∃ s : Finset ↑A,
    (∃ c : Fin r, ∀ a ∈ s, color a = c) ∧
      ∑ a ∈ s, (a : ℕ) = n

/-- `A` is Ramsey `r`-complete: for every coloring of `A`, the threshold may
depend on that coloring, and every integer beyond it is a monochromatic sum
of finitely many distinct elements of `A`. -/
def RamseyComplete (r : ℕ) (A : Set ℕ) : Prop :=
  ∀ color : Coloring A r, ∃ threshold : ℕ, ∀ n ≥ threshold,
    MonochromaticSum A r color n

/-- The two-color specialization appearing in Erdős Problem 54. -/
abbrev RamseyTwoComplete (A : Set ℕ) : Prop := RamseyComplete 2 A

/-- The number of elements of `A` in the integer interval `{1, …, N}`. -/
noncomputable def countUpTo (A : Set ℕ) (N : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 N).filter fun a ↦ a ∈ A).card

/-- The `O((log N)^2)` counting bound, with the usual "for all sufficiently
large `N`" interpretation. -/
def HasLogSquaredCountingBound (A : Set ℕ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ᶠ N : ℕ in atTop,
    (countUpTo A N : ℝ) ≤ C * (Real.log (N : ℝ)) ^ 2

/-- The Conlon--Fox--Pham resolution of Erdős Problem 54: a positive Ramsey
`2`-complete set exists with eventual `O((log N)^2)` counting function. -/
theorem erdos_54 :
    ∃ A : Set ℕ,
      PositiveNatSet A ∧ RamseyTwoComplete A ∧ HasLogSquaredCountingBound A := by
  sorry

end Erdos54
