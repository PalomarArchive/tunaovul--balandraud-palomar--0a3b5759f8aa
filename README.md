# Balandraud's theorem (Selfridge's conjecture) in Lean 4: Palomar entry

A [Palomar](https://palomar-registry.org/) submission of a complete Lean 4 / Mathlib proof of
Balandraud's theorem: for every prime $p$, the largest subset of $\mathbb{Z}/p\mathbb{Z}$ with no
nonempty subset summing to $0$ has exactly $k$ elements, where $k$ is the largest integer with
$k(k+1)/2 < p$. This is the exact threshold, for prime moduli, in
[Erdős problem #540](https://www.erdosproblems.com/540).

Submissions go through the form at https://submit.palomar-registry.org/.

## The statement

`Challenge.lean` imports Mathlib only:

```lean
def Erdos540.HasZeroSubsetSum {G : Type*} [AddCommMonoid G] (A : Finset G) : Prop :=
  ∃ S : Finset G, S ⊆ A ∧ S.Nonempty ∧ S.sum id = 0

theorem Balandraud.selfridge_conjecture :
    ∀ p : ℕ, p.Prime →
      (∀ A : Finset (ZMod p), ¬ Erdos540.HasZeroSubsetSum A → A.card * (A.card + 1) < 2 * p) ∧
      (∀ k : ℕ, k * (k + 1) < 2 * p →
        ∃ A : Finset (ZMod p), A.card = k ∧ ¬ Erdos540.HasZeroSubsetSum A)
```

`Erdos540.HasZeroSubsetSum` is the definition of
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures) at
commit `54914c8e4fcb429392af49d784274db329ae9feb` (`FormalConjectures/ErdosProblems/540.lean`),
copied in the same source form. The first conjunct is the upper bound, the second says it is
attained (by $\{1,\dots,k\}$). Since $k(k+1)$ is even, $k(k+1) < 2p$ is $k(k+1)/2 < p$.

## Layout

- `Challenge.lean`: the statement above, with `sorry`.
- `Solution.lean`: the same theorem, proved by `Balandraud.balandraud`.
- `Balandraud/Statement.lean`: the copied definition and `Balandraud.statement`, whose body is the
  type of `selfridge_conjecture`.
- `Balandraud/ZeroSum.lean`, `Balandraud/Proof.lean`: the proof (about 1,570 lines).
- `comparator.json`, `formalization.yaml`: Palomar metadata.

## The proof

The proof follows Balandraud's polynomial-method argument (*Addition theorems in
$\mathbb{F}_p$ via the polynomial method*, arXiv:1702.06419), specialised to zero-sum-free sets,
on top of Mathlib's Combinatorial Nullstellensatz. A reverse form of the Nullstellensatz shows
that the key coefficient is nonzero, by exhibiting a grid on which the polynomial vanishes at
every point but one; no coefficient is computed. The header of `Balandraud/Proof.lean` describes
its seven parts.

This repository is a port of
[balandraud-lean](https://github.com/tunaovul/balandraud-lean/tree/be42d6530e9f868d12ccd69f95a5c27c73fe7fd2)
(Lean v4.33.1, built against formal-conjectures) to Lean v4.35.0, Mathlib `v4.35.0` alone, and
the module system. The mathematical argument is unchanged. The changes to the proof text are:

- `MvPolynomial.coeff` no longer exists (coefficients are now `AddMonoidAlgebra.coeff`, argument
  order `p.coeff m`): five occurrences of `coeff m p` became `p.coeff m`.
- Deprecated lemma names replaced by their new names: `if_pos` → `ite_eq_left`,
  `if_neg` → `ite_eq_right`, `dif_pos` → `dite_eq_left` (20 occurrences).
- Module headers: every file starts with `module`, uses `public import`, and opens
  `@[expose] public section`.

## Checking

```text
lake exe cache get
lake build
ruby scripts/validate-formalization.rb
./scripts/verify-comparator.sh     # Linux with bubblewrap, as in Palomar's CI
```

`#print axioms Balandraud.selfridge_conjecture` gives exactly `propext`, `Classical.choice` and
`Quot.sound`.

## Provenance and AI use

The proof was written by AI agents (Claude Fable 5.2 for the proof; Claude Opus 5.5 for
orchestration, cleanup and this port) in Claude Code, inside a research harness with a locked
statement, kernel-checked verification and standard axioms only. No human wrote the Lean proof;
the human maintainer chose the target and approved the formal statement before any proving. See
`formalization.yaml` for details.

## References

- É. Balandraud, *An addition theorem and maximal zero-sum free sets in ℤ/pℤ*, Israel J. Math.
  188 (2012), 405–429; erratum, Israel J. Math. 192 (2012), 1009–1010.
- É. Balandraud, *Addition theorems in 𝔽_p via the polynomial method*, arXiv:1702.06419.

## Licence

Apache-2.0 (`LICENSE`). `Erdos540.HasZeroSubsetSum` is copied from formal-conjectures
(Apache-2.0, copyright The Formal Conjectures Authors).
