import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 4 ≤ k →
    ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      G.chromaticNumber = k ∧
      (∀ v : Fin n, (G.induce {w : Fin n | w ≠ v}).chromaticNumber < k) ∧
      (∀ e : Sym2 (Fin n),
        e ∈ G.edgeSet → (G.deleteEdges {e}).chromaticNumber = k)
