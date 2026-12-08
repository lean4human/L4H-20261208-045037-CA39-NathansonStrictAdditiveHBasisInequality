import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Order.Lattice.Nat

open scoped Pointwise

/-- The largest endpoint of an initial segment contained in the h-fold sumset.
The proposition uses this quantity only when the sumset contains zero. -/
noncomputable def nathansonSegmentLength (h : ℕ) (A : Finset ℤ) : ℕ :=
  sSup {n : ℕ | ∀ i : ℕ, i ≤ n → ((i : ℤ) ∈ h • A)}

/-- The largest endpoint attainable by a k-element set of nonnegative integers. -/
noncomputable def nathansonNonnegativeMaximum (h k : ℕ) : ℕ :=
  sSup {n : ℕ | ∃ B : Finset ℕ, B.card = k ∧ ∀ i : ℕ, i ≤ n → i ∈ h • B}

/-- Nathanson, arXiv:2605.26425v3, Problem 12(2). -/
def wishpool_target_prop : Prop :=
  ∀ h k : ℕ, 2 ≤ h → 2 ≤ k → ∀ A : Finset ℤ, A.card = k →
    (∃ a ∈ A, a < 0) → (0 : ℤ) ∈ h • A →
      nathansonSegmentLength h A < nathansonNonnegativeMaximum h k
