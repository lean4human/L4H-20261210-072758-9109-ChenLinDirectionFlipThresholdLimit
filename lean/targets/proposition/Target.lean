import Mathlib

open scoped BigOperators

def ChenLinFlipTarget.IsTournament {V : Type*} (R : V → V → Prop) : Prop :=
  (∀ v, ¬ R v v) ∧ ∀ u v, u ≠ v → Xor (R u v) (R v u)

abbrev ChenLinFlipTarget.Sign := {z : ℤ // z = -1 ∨ z = 1}

def ChenLinFlipTarget.flips {k : ℕ} (x : Fin k → ChenLinFlipTarget.Sign) : ℕ :=
  ∑ i : Fin k, if h : i.val + 1 < k then
    (if (x i : ℤ) * (x ⟨i.val + 1, h⟩ : ℤ) = -1 then 1 else 0) else 0

def ChenLinFlipTarget.ArcPreserving {k : ℕ} {V : Type*} (R : V → V → Prop)
    (x : Fin k → ChenLinFlipTarget.Sign) (φ : Fin (k + 1) → V) : Prop :=
  ∀ i : Fin k, if (x i : ℤ) = 1 then R (φ i.castSucc) (φ i.succ)
    else R (φ i.succ) (φ i.castSucc)

noncomputable def ChenLinFlipTarget.density {k : ℕ} {V : Type*} [Fintype V]
    (R : V → V → Prop) (x : Fin k → ChenLinFlipTarget.Sign) : ℝ :=
  (Nat.card {φ : Fin (k + 1) → V // ChenLinFlipTarget.ArcPreserving R x φ} : ℝ) /
    (Fintype.card V : ℝ) ^ (k + 1)

def ChenLinFlipTarget.TAS {k : ℕ} (x : Fin k → ChenLinFlipTarget.Sign) : Prop :=
  ∀ (V : Type) [Fintype V] [Nonempty V] (R : V → V → Prop),
    ChenLinFlipTarget.IsTournament R → ChenLinFlipTarget.density R x ≤ (1 / 2 : ℝ) ^ k

noncomputable def ChenLinFlipTarget.thresholds (k : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (k + 1)).filter fun m =>
    ∀ x : Fin k → ChenLinFlipTarget.Sign, ChenLinFlipTarget.flips x < m → ChenLinFlipTarget.TAS x

private theorem ChenLinFlipTarget.thresholds_nonempty (k : ℕ) :
    (ChenLinFlipTarget.thresholds k).Nonempty := by
  classical
  exact ⟨0, by simp [ChenLinFlipTarget.thresholds]⟩

noncomputable def ChenLinFlipTarget.f (k : ℕ) : ℕ :=
  (ChenLinFlipTarget.thresholds k).max' (ChenLinFlipTarget.thresholds_nonempty k)

def wishpool_target_prop : Prop :=
  ∃ L : ℝ, ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, 1 ≤ K ∧
    ∀ k : ℕ, K ≤ k → |(ChenLinFlipTarget.f k : ℝ) / (k : ℝ) - L| < ε
