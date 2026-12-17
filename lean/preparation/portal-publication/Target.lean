import Mathlib

open Cardinal

def wishpool_target_prop : Prop :=
  ∃ (V : Type) (G : SimpleGraph V),
    G.chromaticCardinal = ℵ_ 1 ∧
    Cardinal.mk V = ℵ_ 1 ∧
    ∃ c > (0 : ℝ), ∀ A : Finset V,
      ∃ I : Finset V, I ⊆ A ∧ G.IsIndepSet (I : Set V) ∧
        c * (A.card : ℝ) ≤ (I.card : ℝ)
