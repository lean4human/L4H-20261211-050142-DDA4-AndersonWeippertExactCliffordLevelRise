import Mathlib
import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have h1 := h 1 1 (1 : Matrix (Fin 1 → ZMod 2) (Fin 1 → ZMod 2) ℂ)
    (by decide) (by decide) (OneMemClass.one_mem _)
  have hone1 : (1 : Matrix (Fin 1 → ZMod 2) (Fin 1 → ZMod 2) ℂ) ∈
      {P : Matrix (Fin 1 → ZMod 2) (Fin 1 → ZMod 2) ℂ |
        ∃ (phase : ℂ) (shift phaseBits : Fin 1 → ZMod 2), ‖phase‖ = 1 ∧
          P = fun row column => phase * ∏ t : Fin 1,
            if row t = column t + shift t
            then (-1 : ℂ) ^ (phaseBits t * column t).val
            else 0} := by
    refine ⟨1, 0, 0, by simp, ?_⟩
    ext row col
    simp only [Matrix.one_apply, one_mul, Pi.zero_apply, add_zero, zero_mul, ZMod.val_zero,
      pow_zero, Fin.prod_univ_one]
    by_cases heq : row = col
    · subst heq
      simp
    · have hne : row 0 ≠ col 0 := by
        intro h0
        apply heq
        ext i
        fin_cases i
        exact h0
      simp [heq, hne]
  have hmem1 : (1 : Matrix (Fin 1 → ZMod 2) (Fin 1 → ZMod 2) ℂ) ∉ (∅ : Set _) :=
    Set.notMem_empty _
  have hpow : ∃ m : ℕ, 0 < m ∧
      (1 : Matrix (Fin 1 → ZMod 2) (Fin 1 → ZMod 2) ℂ) ^ (2 ^ m) ∈
        {P : Matrix (Fin 1 → ZMod 2) (Fin 1 → ZMod 2) ℂ |
          ∃ (phase : ℂ) (shift phaseBits : Fin 1 → ZMod 2), ‖phase‖ = 1 ∧
            P = fun row column => phase * ∏ t : Fin 1,
              if row t = column t + shift t
              then (-1 : ℂ) ^ (phaseBits t * column t).val
              else 0} := by
    refine ⟨1, by decide, ?_⟩
    simpa using hone1
  have hres := h1 hone1 hmem1 hpow
  apply hres.2
  refine ⟨1, 0, 0, by simp, ?_⟩
  ext row col
  simp only [Matrix.one_apply, one_mul, Pi.zero_apply, add_zero, zero_mul, ZMod.val_zero,
    pow_zero, Fin.prod_univ_two, ite_self]
  by_cases h0 : row 0 = col 0
  · by_cases h1' : row 1 = col 1
    · have htail : Fin.tail row = Fin.tail col := by
        ext i
        fin_cases i
        exact h1'
      simp [h0, h1', htail]
    · have htail : Fin.tail row ≠ Fin.tail col := by
        intro ht
        apply h1'
        exact congrFun ht 0
      simp [h0, h1', htail]
  · simp [h0]
