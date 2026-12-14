/-
`Erdos540.HasZeroSubsetSum` below is copied verbatim from google-deepmind/formal-conjectures,
commit 54914c8e4fcb429392af49d784274db329ae9feb, `FormalConjectures/ErdosProblems/540.lean`
(Copyright 2026 The Formal Conjectures Authors, Apache License 2.0).
-/
module

public import Mathlib

/-!
# Balandraud's theorem (Selfridge's conjecture): statement

For a prime `p`, call `A ⊆ ℤ/pℤ` *zero-sum-free* if no nonempty subset of `A` sums to `0`.
Selfridge conjectured, and Balandraud proved (*An addition theorem and maximal zero-sum free sets
in ℤ/pℤ*, Israel J. Math. 188 (2012), 405–429), that the largest zero-sum-free subset of `ℤ/pℤ`
has exactly `k` elements, where `k` is the largest integer with `k(k+1)/2 < p`. This settles
Erdős Problem #540 (erdosproblems.com/540) for prime moduli with the exact constant.

`Balandraud.selfridge_conjecture` states this in two parts, for every prime `p`:
1. (upper bound) every zero-sum-free `A ⊆ ZMod p` satisfies `|A|(|A|+1) < 2p`;
2. (sharpness) every `k` with `k(k+1) < 2p` is the size of some zero-sum-free `A ⊆ ZMod p`.

Since `k(k+1)` is even, `k(k+1) < 2p` is the integer form of `k(k+1)/2 < p`; so the two parts
together say that the maximum size is the largest `k` with `k(k+1)/2 < p`.

## Conventions

* `Erdos540.HasZeroSubsetSum A` means that some nonempty `S ⊆ A` has `∑_{x ∈ S} x = 0`. It is the
  definition of google-deepmind/formal-conjectures (commit 54914c8e,
  `FormalConjectures/ErdosProblems/540.lean`), restated here in the same source form because a
  Challenge may import only Mathlib. Comparator checks that it is the same term as the copy used
  by the proof. A zero-sum-free set is one with `¬ Erdos540.HasZeroSubsetSum A`.
* `A.card` is the number of elements of the finite set `A`. Subsets of `ZMod p` are finite sets
  of residues, so repeated elements are not allowed.
* The statement quantifies over all natural numbers `p` with `p.Prime`; `p = 2` is included
  (there the maximum is `k = 1`).
* The type of `selfridge_conjecture` is, word for word, the body of the proposition
  `Balandraud.statement` in `Balandraud/Statement.lean`, the statement the proof development
  proves (`Balandraud.balandraud : Balandraud.statement`).
-/

@[expose] public section

namespace Erdos540

/-- A finite set has a non-empty subset whose sum is zero. -/
def HasZeroSubsetSum {G : Type*} [AddCommMonoid G] (A : Finset G) : Prop :=
  ∃ S : Finset G, S ⊆ A ∧ S.Nonempty ∧ S.sum id = 0

end Erdos540

namespace Balandraud

/-- **Balandraud's theorem (Selfridge's conjecture).** For every prime `p`:
1. every `A ⊆ ZMod p` with no nonempty zero-sum subset satisfies `|A|(|A|+1) < 2p`;
2. for every `k` with `k(k+1) < 2p` there is a set `A ⊆ ZMod p` of exactly `k` elements with no
   nonempty zero-sum subset.

So the largest zero-sum-free subset of `ZMod p` has exactly `k` elements, `k` the largest integer
with `k(k+1)/2 < p`. -/
theorem selfridge_conjecture :
    ∀ p : ℕ, p.Prime →
      (∀ A : Finset (ZMod p), ¬ Erdos540.HasZeroSubsetSum A → A.card * (A.card + 1) < 2 * p) ∧
      (∀ k : ℕ, k * (k + 1) < 2 * p →
        ∃ A : Finset (ZMod p), A.card = k ∧ ¬ Erdos540.HasZeroSubsetSum A) := by
  sorry

end Balandraud
