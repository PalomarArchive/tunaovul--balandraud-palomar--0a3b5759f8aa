/-
`Erdos540.HasZeroSubsetSum` below is copied verbatim from google-deepmind/formal-conjectures,
commit 54914c8e4fcb429392af49d784274db329ae9feb, `FormalConjectures/ErdosProblems/540.lean`
(Copyright 2026 The Formal Conjectures Authors, Apache License 2.0).
-/
module

public import Mathlib

/-!
# Balandraud's theorem (Selfridge's conjecture): the statement

For every prime `p`, the largest subset of `ZMod p` with no nonempty zero-sum subset has exactly
`k` elements, where `k` is the largest integer with `k(k+1)/2 < p`. This is Erdős Problem #540
for prime moduli. `statement` says this in two parts:
1. every zero-sum-free `A ⊆ ZMod p` satisfies `|A|(|A|+1) < 2p`;
2. every `k` with `k(k+1) < 2p` is the size of some zero-sum-free `A ⊆ ZMod p`.

Since `k(k+1)` is even, `k(k+1) < 2p` is the integer form of `k(k+1)/2 < p`.

`Erdos540.HasZeroSubsetSum A` (some nonempty `S ⊆ A` has `∑ S = 0`) is the definition of
google-deepmind/formal-conjectures at commit 54914c8e, `FormalConjectures/ErdosProblems/540.lean`,
copied here so that the development depends on Mathlib only. `Challenge.lean` restates it in the
same source form, and Comparator checks that the two are the same term.

## References

* É. Balandraud, *An addition theorem and maximal zero-sum free sets in ℤ/pℤ*,
  Israel J. Math. 188 (2012), 405–429; erratum, Israel J. Math. 192 (2012), 1009–1010.
* É. Balandraud, *Addition theorems in 𝔽_p via the polynomial method*, arXiv:1702.06419.
-/

@[expose] public section

namespace Erdos540

/-- A finite set has a non-empty subset whose sum is zero. -/
def HasZeroSubsetSum {G : Type*} [AddCommMonoid G] (A : Finset G) : Prop :=
  ∃ S : Finset G, S ⊆ A ∧ S.Nonempty ∧ S.sum id = 0

end Erdos540

namespace Balandraud

def statement : Prop :=
  ∀ p : ℕ, p.Prime →
    (∀ A : Finset (ZMod p), ¬ Erdos540.HasZeroSubsetSum A → A.card * (A.card + 1) < 2 * p) ∧
    (∀ k : ℕ, k * (k + 1) < 2 * p →
      ∃ A : Finset (ZMod p), A.card = k ∧ ¬ Erdos540.HasZeroSubsetSum A)

end Balandraud
