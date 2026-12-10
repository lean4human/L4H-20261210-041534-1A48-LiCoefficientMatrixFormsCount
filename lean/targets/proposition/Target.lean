import Mathlib

/-- A bit string is supported on `P` when its bits outside `P` are zero. -/
def LiCoefficientMatrixForms.Supported {n : ℕ} (P : Finset (Fin n))
    (x : Fin (2 ^ n)) : Prop :=
  ∀ i : Fin n, i ∉ P → x.val.testBit i.val = false

/-- Ordered row and column factors with both bit values occurring at every qubit. -/
structure LiCoefficientMatrixForms.Config (n p : ℕ) where
  P : Finset (Fin n)
  nonempty : P.Nonempty
  x : Fin (2 ^ n)
  y : Fin (2 ^ n)
  x_supported : LiCoefficientMatrixForms.Supported P x
  y_bits : ∀ i : Fin n, y.val.testBit i.val =
    if i ∈ P then !(x.val.testBit i.val) else false
  first_zero : ∀ q ∈ P, (∀ i ∈ P, i ≤ q) → x.val.testBit q.val = false
  sigma : Fin p → Fin (2 ^ n)
  increasing : StrictMono sigma
  sigma_supported : ∀ j, LiCoefficientMatrixForms.Supported Pᶜ (sigma j)
  varying : ∀ i : Fin n, i ∉ P →
    (∃ j, (sigma j).val.testBit i.val = false) ∧
    (∃ j, (sigma j).val.testBit i.val = true)

/-- Adding the disjoint row and column words gives an occupied basis label. -/
def LiCoefficientMatrixForms.occupied {n p : ℕ}
    (c : LiCoefficientMatrixForms.Config n p) (r : Fin 2) (j : Fin p) : ℕ :=
  (if r = 0 then c.x.val else c.y.val) + (c.sigma j).val

/-- Each entry is the zero-based rank of its basis label in the ordered support. -/
noncomputable def LiCoefficientMatrixForms.form {n p : ℕ}
    (c : LiCoefficientMatrixForms.Config n p) : Fin 2 → Fin p → Fin (2 * p) :=
  fun r j =>
    ⟨(Finset.univ.filter fun z : Fin 2 × Fin p =>
        LiCoefficientMatrixForms.occupied c z.1 z.2 <
          LiCoefficientMatrixForms.occupied c r j).card, by
      have h := Finset.card_lt_card (Finset.filter_ssubset.mpr
        (show ∃ z ∈ (Finset.univ : Finset (Fin 2 × Fin p)),
          ¬ LiCoefficientMatrixForms.occupied c z.1 z.2 <
            LiCoefficientMatrixForms.occupied c r j from
          ⟨(r, j), Finset.mem_univ _, lt_irrefl _⟩))
      simpa using h⟩

/-- All coefficient-index arrays realized as the number of qubits varies. -/
def LiCoefficientMatrixForms.forms (p : ℕ) : Set (Fin 2 → Fin p → Fin (2 * p)) :=
  {f | ∃ n, ∃ c : LiCoefficientMatrixForms.Config n p, LiCoefficientMatrixForms.form c = f}

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → (LiCoefficientMatrixForms.forms p).ncard = 2 ^ (p - 1)
