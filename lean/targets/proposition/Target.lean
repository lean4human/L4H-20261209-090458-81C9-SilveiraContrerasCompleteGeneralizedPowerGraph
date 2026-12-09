import Mathlib

universe u

/-- `y` is an ordered, nonempty product of conjugates of `x`. -/
private def silveiraContrerasConjugateProduct {G : Type u} [Group G] (x y : G) : Prop :=
  ∃ xs : List G, xs ≠ [] ∧ (∀ z ∈ xs, ∃ g : G, g⁻¹ * x * g = z) ∧ xs.prod = y

/-- The full undirected generalized power graph from Section 1 of arXiv:2611.17525v1. -/
def silveiraContrerasFullPowerGraph (G : Type u) [Group G] : SimpleGraph G where
  Adj x y := x ≠ y ∧
    (silveiraContrerasConjugateProduct x y ∨ silveiraContrerasConjugateProduct y x)
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- The classification asked for in Silveira and Contreras Rojas's Problem 3.14. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type u) [Group G] [Finite G],
    silveiraContrerasFullPowerGraph G = ⊤ ↔
      ∀ (N M : Subgroup G), N.Normal → M.Normal → N ≤ M ∨ M ≤ N
