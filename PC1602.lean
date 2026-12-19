import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.Tactic.Abel

/-!
# Algebra for the contractible-orbit criterion

The arguments below concern the filtration on the base, the choice
of a primitive class avoiding a finite test complex, the new
factor in the graded bar complex, and descent in bar length. All results
state their algebraic hypotheses explicitly. They do not formalize the
topological constructions or the symplectic comparison theorem.
-/

namespace PC1602

section Filtration

variable {G : ℕ → Type*} [∀ j, AddCommGroup (G j)]
variable (f : ∀ j, G j →+ G (j + 1))

/-- Compose successive changes of coefficients. -/
def carry (x : G 0) : (j : ℕ) → G j
  | 0 => x
  | j + 1 => f j (carry x j)

/-- Relative homology detects membership in the preceding stage by
exactness. A map that vanishes relatively lowers this stage. -/
theorem passesThroughBase
    (F : ∀ j, ℕ → AddSubgroup (G j))
    (P : ℕ → ℕ → Type*) [∀ j r, AddCommGroup (P j r)]
    (rel : ∀ j r, G j →+ P j r)
    (exactness : ∀ j r y, y ∈ F j (r + 1) → rel j r y = 0 → y ∈ F j r)
    (pres : ∀ j r y, y ∈ F j r → f j y ∈ F (j + 1) r)
    (vanish : ∀ j r y, y ∈ F j (r + 1) → rel (j + 1) r (f j y) = 0)
    (bottom : ∀ j, F j 0 = ⊥)
    (x : G 0) (n : ℕ) (top : x ∈ F 0 (n + 1)) :
    carry f x (n + 1) = 0 := by
  have step : ∀ j r : ℕ, j + r = n + 1 → carry f x j ∈ F j r := by
    intro j
    induction j with
    | zero =>
      intro r hr
      simp only [Nat.zero_add] at hr
      rw [hr]
      exact top
    | succ j ih =>
      intro r hr
      have old := ih (r + 1) (by omega)
      exact exactness _ _ _ (pres _ _ _ old) (vanish _ _ _ old)
  have final := step (n + 1) 0 rfl
  rw [bottom] at final
  exact final

end Filtration

section Primitive

variable {k V : Type*} [Field k] [AddCommGroup V] [Module k V]

/-- A functional detecting a liftable class, vanishing on the finite
test image K and the decomposable classes D. -/
theorem primitiveSelection (W K D : Submodule k V)
    (large : ¬ FiniteDimensional k W)
    [FiniteDimensional k K] [FiniteDimensional k D] :
    ∃ x ∈ W, ∃ f : V →ₗ[k] k, f x = 1 ∧
       (∀ y ∈ K, f y = 0) ∧ (∀ y ∈ D, f y = 0) := by
  have outside : ¬ W ≤ K ⊔ D := by
    intro h
    exact large (Module.Finite.of_injective (Submodule.inclusion h)
      (Submodule.inclusion_injective h))
  obtain ⟨x, hx, h⟩ : ∃ x ∈ W, x ∉ K ⊔ D := by
    by_contra! h
    exact outside (fun {_} hy => h _ hy)
  have hx' : (K ⊔ D).mkQ x ≠ 0 := by
    intro he
    apply h
    simpa only [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] using he
  obtain ⟨g, hg⟩ := Module.Projective.exists_dual_eq_one k hx'
  have kill : ∀ y ∈ K ⊔ D, (g.comp (K ⊔ D).mkQ) y = 0 := by
    intro y hy
    have he : (K ⊔ D).mkQ y = 0 := by
      simpa only [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] using hy
    rw [LinearMap.comp_apply, he, map_zero]
  exact ⟨x, hx, g.comp (K ⊔ D).mkQ, hg,
    fun y hy => kill y (Submodule.mem_sup_left hy),
    fun y hy => kill y (Submodule.mem_sup_right hy)⟩

end Primitive

section Fresh

open scoped TensorProduct
variable {k A B : Type*} [Field k] [AddCommGroup A] [Module k A]
  [AddCommGroup B] [Module k B]

/-- The tensor differential. The involution s represents the Koszul sign. -/
def total (d s : A →ₗ[k] A) (b : B →ₗ[k] B) :
    A ⊗[k] B →ₗ[k] A ⊗[k] B :=
  TensorProduct.map d LinearMap.id + TensorProduct.map s b

/-- Tensoring with an augmentation functional that is already a boundary
induces the zero map, with explicit chain homotopy for arbitrary chains. -/
theorem freshContraction (d s : A →ₗ[k] A) (b : B →ₗ[k] B)
    (inv : ∀ a, s (s a) = a) (anti : ∀ a, d (s a) = -s (d a))
    (w eps : B) (lift : b w = eps) (a : A) :
    total d s b (s a ⊗ₜ[k] w) + s (d a) ⊗ₜ[k] w = a ⊗ₜ[k] eps := by
  simp only [total, LinearMap.add_apply, TensorProduct.map_tmul, LinearMap.id_apply,
    inv, anti, lift, TensorProduct.neg_tmul]
  abel

/-- The functional extracting the coefficient of a new generator x
multiplied by x is augmentation. The Leibniz rule is for coefficients
of degree one in that generator. -/
theorem freshCoefficient {R : Type*} [Mul R] (eps delta : R → k)
    (prod : ∀ a b, delta (a * b) = eps a * delta b + delta a * eps b)
    (x : R) (hx : eps x = 0) (dx : delta x = 1) :
    (fun a => delta (a * x)) = eps := by
  funext a
  simp [prod, hx, dx]

end Fresh

section Bar

variable {C : Type*} [AddCommGroup C]

/-- A complex with finite bar-length support for each individual chain.
The internal chain degrees can be unbounded below.
The projections are endomorphisms of the total direct sum. -/
structure LengthData (C : Type*) [AddCommGroup C] where
  d : C →+ C
  v : C →+ C
  h : C →+ C
  p : ℕ → C →+ C
  square : ∀ z, d (d z) = 0
  diagonal : ∀ i z, p i (p i z) = p i z
  off : ∀ i j z, i ≠ j → p i (p j z) = 0
  split : ∀ i z, p i (d z) = v (p i z) + h (p (i + 1) z)
  first : ∀ z, h (p 0 z) = 0
  finite : ∀ z, ∃ n, ∀ i, n ≤ i → p i z = 0
  detect : ∀ z, (∀ i, p i z = 0) → z = 0

namespace LengthData

variable (B : LengthData C)

/-- Exactness of the horizontal differential on vertical homology.
The equation on the right is equality modulo vertical boundaries. -/
def pageExact : Prop :=
  ∀ n z, B.v (B.p n z) = 0 → (∃ t, B.h (B.p n z) = B.v t) →
    ∃ a b, B.v (B.p (n+1) a) = 0 ∧
      B.p n z = B.h (B.p (n+1) a) + B.v (B.p n b)

/-- An explicit finite descent argument. In particular it uses no
convergence assumption for an unbounded spectral sequence. -/
theorem directSumAcyclic (ex : B.pageExact) (z : C) (hz : B.d z = 0) :
    ∃ w, B.d w = z := by
  obtain ⟨N, hN⟩ := B.finite z
  induction N generalizing z with
  | zero =>
    exact ⟨0, by rw [map_zero, B.detect z (fun i => hN i (Nat.zero_le _))]⟩
  | succ n ih =>
    have vz : B.v (B.p n z) = 0 := by
      have e := B.split n z
      rw [hz, map_zero, hN (n+1) le_rfl, map_zero, add_zero] at e
      exact e.symm
    have hz' : ∃ t, B.h (B.p n z) = B.v t := by
      cases n with
      | zero => exact ⟨0, by rw [B.first, map_zero]⟩
      | succ m =>
        have e := B.split m z
        rw [hz, map_zero] at e
        exact ⟨-B.p m z, by rw [map_neg]; exact eq_neg_of_add_eq_zero_right e.symm⟩
    obtain ⟨a, b, va, hb⟩ := ex n z vz hz'
    let w := B.p (n+1) a + B.p n b
    have cut : ∀ i, n ≤ i → B.p i (z - B.d w) = 0 := by
      intro i hi
      rw [map_sub, B.split]
      unfold w
      rw [map_add, map_add (B.p (i + 1))]
      rcases eq_or_lt_of_le hi with e | e
      · subst i
        rw [B.off n (n+1) a (by omega), B.diagonal, B.diagonal,
          B.off (n+1) n b (by omega), zero_add, add_zero, hb, add_comm, sub_self]
      · rw [hN i (by omega), B.off i n b (by omega), add_zero,
          B.off (i+1) (n+1) a (by omega), B.off (i+1) n b (by omega), zero_add,
          map_zero, add_zero]
        by_cases eq : i = n+1
        · subst i
          rw [B.diagonal, va, sub_self]
        · rw [B.off i (n+1) a eq, map_zero, sub_self]
    obtain ⟨u, hu⟩ := ih _ (by rw [map_sub, hz, B.square, sub_self]) cut
    exact ⟨u+w, by rw [map_add, hu, sub_add_cancel]⟩

end LengthData
end Bar

#print axioms passesThroughBase
#print axioms primitiveSelection
#print axioms freshCoefficient
#print axioms freshContraction
#print axioms LengthData.directSumAcyclic

end PC1602
