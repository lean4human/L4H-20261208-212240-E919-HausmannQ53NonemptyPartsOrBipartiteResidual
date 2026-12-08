import Mathlib

/-- Hausmann, arXiv:2611.05178v1, Question 5.3 with the scope condition that
both parts are nonempty or the induced graph on the residual part is bipartite. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V]
      (G : SimpleGraph V) [DecidableRel G.Adj],
    (∀ v, G.degree v ≤ 3) →
    (¬ ∃ s : Finset V, G.IsNClique 3 s) →
    ∃ L R : Set V, Disjoint L R ∧ L ∪ R = Set.univ ∧ G.IsIndepSet L ∧
      ((L.Nonempty ∧ R.Nonempty) ∨ (G.induce R).Colorable 2) ∧
      ∀ (C : (G.induce R).ConnectedComponent) (v : V), v ∈ L →
        (G.induce (Subtype.val '' C.supp ∪ {v})).Colorable 2
