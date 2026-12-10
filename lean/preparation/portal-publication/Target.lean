import Mathlib

open Finset BigOperators Matrix

def KurkovA396563.Chain (n m : ℕ) := {j : Fin m → Fin (n + 1) // Antitone j}

noncomputable instance (n m : ℕ) : Fintype (KurkovA396563.Chain n m) := by
  classical
  unfold KurkovA396563.Chain
  infer_instance

def KurkovA396563.B (n k m : ℕ) : ℚ :=
  Matrix.det (fun i j : Fin k =>
    (Nat.stirlingFirst (n + m + (i.val + 1)) (n + (j.val + 1)) : ℚ))

def KurkovA396563.sourceTerm {n m : ℕ} (k : ℕ) (j : KurkovA396563.Chain n m) : ℚ :=
  (-1 : ℚ) ^ (∑ t : Fin m, (j.val t).val) *
    (∏ q : Fin m, ∏ p ∈ Ioi q,
      (((j.val q).val : ℚ) - (j.val p).val + p.val - q.val) ^ 2) *
    ∏ t : Fin m,
      ((n + t.val).descFactorial (j.val t).val : ℚ) *
        ((n - (j.val t).val + (t.val + 1) : ℕ) : ℚ) ^ (n + k) /
          (((j.val t).val + m - (t.val + 1)).factorial : ℚ)

noncomputable def KurkovA396563.sourceRHS (n k m : ℕ) : ℚ :=
  (∑ j : KurkovA396563.Chain n m, KurkovA396563.sourceTerm k j) /
    (∏ i : Fin m, ((n + i.val).factorial : ℚ))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (k : ℕ) (m : ℕ), 1 ≤ m →
    KurkovA396563.B n k m = KurkovA396563.sourceRHS n k m
