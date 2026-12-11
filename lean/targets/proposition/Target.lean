import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let Gate (n : ℕ) := Matrix (Fin n → ZMod 2) (Fin n → ZMod 2) ℂ
  let pauli (n : ℕ) : Set (Gate n) :=
    {P | ∃ (phase : ℂ) (shift phaseBits : Fin n → ZMod 2), ‖phase‖ = 1 ∧
      P = fun row column => phase * ∏ t : Fin n,
        if row t = column t + shift t
        then (-1 : ℂ) ^ (phaseBits t * column t).val
        else 0}
  let hierarchy (n level : ℕ) : Set (Gate n) :=
    match level with
    | 0 => ∅
    | k + 1 =>
      Nat.rec (motive := fun _ => Set (Gate n)) (pauli n)
        (fun _ previous =>
          {V | V ∈ Matrix.unitaryGroup (Fin n → ZMod 2) ℂ ∧
            ∀ P ∈ pauli n, V * P * star V ∈ previous}) k
  let controlled (n : ℕ) (U : Gate n) : Gate (n + 1) :=
    fun row column =>
      if row 0 = column 0 then
        if row 0 = 1 then U (Fin.tail row) (Fin.tail column)
        else (1 : Gate n) (Fin.tail row) (Fin.tail column)
      else 0
  ∃ (n k : ℕ) (U : Gate n),
    0 < n ∧ 0 < k ∧
    U ∈ Matrix.unitaryGroup (Fin n → ZMod 2) ℂ ∧
    U ∈ hierarchy n k ∧ U ∉ hierarchy n (k - 1) ∧
    (∃ m : ℕ, 0 < m ∧ U ^ (2 ^ m) ∈ pauli n) ∧
    ¬ (controlled n U ∈ hierarchy (n + 1) (k + 1) ∧
      controlled n U ∉ hierarchy (n + 1) k)
