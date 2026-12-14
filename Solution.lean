module

public import Balandraud

/-!
# Balandraud's theorem (Selfridge's conjecture): proof

The proof development is in `Balandraud/Proof.lean`, which proves
`Balandraud.balandraud : Balandraud.statement`. The type of `Balandraud.selfridge_conjecture`
below is the body of `Balandraud.statement` (`Balandraud/Statement.lean`), so the proof is that
theorem. `Erdos540.HasZeroSubsetSum`, copied from formal-conjectures, is in
`Balandraud/Statement.lean`.

Comparator checks that `Balandraud.selfridge_conjecture` has the same type here as in
`Challenge.lean`, that the definitions it uses agree, and that the proof uses only `propext`,
`Classical.choice` and `Quot.sound`.
-/

public section

namespace Balandraud

/-- **Balandraud's theorem (Selfridge's conjecture).** See `Challenge.lean`. -/
theorem selfridge_conjecture :
    ∀ p : ℕ, p.Prime →
      (∀ A : Finset (ZMod p), ¬ Erdos540.HasZeroSubsetSum A → A.card * (A.card + 1) < 2 * p) ∧
      (∀ k : ℕ, k * (k + 1) < 2 * p →
        ∃ A : Finset (ZMod p), A.card = k ∧ ¬ Erdos540.HasZeroSubsetSum A) :=
  balandraud

end Balandraud
