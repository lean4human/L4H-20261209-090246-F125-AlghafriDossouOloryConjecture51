import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Fintype.Lattice
import Mathlib.Order.Lattice.Nat

open scoped BigOperators

universe u

/-- The number of induced connected vertex sets containing every vertex in `S`. -/
noncomputable def AlghafriDossouOloryConjecture51.markedCount {V : Type u} [Fintype V]
    (B : SimpleGraph V) (S : Finset V) : ℕ :=
  Nat.card {A : Finset V // S ⊆ A ∧ (B.induce (A : Set V)).Connected}

/-- The minimum total triangular cost of `ℓ` nonnegative gaps with sum `m`, for `0 < ℓ`. -/
noncomputable def AlghafriDossouOloryConjecture51.gapMinimum (ℓ m : ℕ) : ℕ :=
  sInf {cost : ℕ | ∃ g : Fin ℓ → ℕ, (∑ i, g i) = m ∧
    (∑ i, (g i + 1).choose 2) = cost}

/-- Alghafri and Dossou-Olory, arXiv:2612.00029v1, §8.3, Conjecture 51. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] (B : SimpleGraph V) (S : Finset V),
    3 ≤ Fintype.card V → B.Connected →
      (∀ v : V, (B.induce ({v}ᶜ : Set V)).Connected) → S.Nonempty →
        1 + AlghafriDossouOloryConjecture51.gapMinimum S.card (Fintype.card V - S.card) ≤
          AlghafriDossouOloryConjecture51.markedCount B S
