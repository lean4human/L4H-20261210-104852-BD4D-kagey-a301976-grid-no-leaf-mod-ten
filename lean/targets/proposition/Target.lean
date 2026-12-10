import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped Classical

/-- For each column, labels 0 and 1 are vertical edges and labels 2 through 4
    are horizontal edges to the next column. -/
abbrev A301976Grid.Edge (n : ℕ) :=
  {p : Fin n × Fin 5 // p.2.val < 2 ∨ p.1.val + 1 < n}

noncomputable instance (n : ℕ) : Fintype (A301976Grid.Edge n) :=
  Fintype.ofFinset (p := {p : Fin n × Fin 5 | p.2.val < 2 ∨ p.1.val + 1 < n})
    ((Finset.univ : Finset (Fin n × Fin 5)).filter
      (fun p ↦ p.2.val < 2 ∨ p.1.val + 1 < n))
    (by intro p; simp)

/-- Every canonical grid-edge label occurs exactly once. -/
noncomputable def A301976Grid.gridEdges (n : ℕ) : Finset (A301976Grid.Edge n) := Finset.univ

/-- The number of selected grid edges incident to a vertex. -/
noncomputable def A301976Grid.degree {n : ℕ} (H : Finset (A301976Grid.Edge n)) (x : Fin 3 × Fin n) : ℕ :=
  (H.filter fun e ↦
    if hk : e.1.2.val < 2 then
      x = (⟨e.1.2.val, by omega⟩, e.1.1) ∨
        x = (⟨e.1.2.val + 1, by omega⟩, e.1.1)
    else
      x = (⟨e.1.2.val - 2, by omega⟩, e.1.1) ∨
        x = (⟨e.1.2.val - 2, by omega⟩, ⟨e.1.1.val + 1, by omega⟩)).card

/-- A spanning edge-subgraph has no leaf. Isolated vertices are allowed. -/
def A301976Grid.NoLeaf {n : ℕ} (H : Finset (A301976Grid.Edge n)) : Prop :=
  ∀ x : Fin 3 × Fin n, A301976Grid.degree H x ≠ 1

/-- The literal number of no-leaf spanning edge-subgraphs of the `3 x n` grid. -/
noncomputable def A301976Grid.a (n : ℕ) : ℕ :=
  ((A301976Grid.gridEdges n).powerset.filter (A301976Grid.NoLeaf (n := n))).card

/-- Kagey’s conjecture in the COMMENTS of OEIS A301976. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n → A301976Grid.a n % 10 = 3
