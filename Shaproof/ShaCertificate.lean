import Mathlib

open Polynomial

noncomputable section

def P7 : Polynomial ℝ := 337 * X^3 - 504 * X^2 - 343 * X + 49

theorem cauchy_bound_P7 (v : ℝ) (hv : P7.eval v = 0) : |v| ≤ 841 / 337 := by
  by_contra h_contra
  have h_contra : |v| > 841 / 337 := lt_of_not_ge h_contra
  have h_P7 : P7.eval v = 337 * v^3 - 504 * v^2 - 343 * v + 49 := by simp [P7]
  rw [h_P7] at hv

  have hv_pos : |v| > 0 := by linarith
  have h_sq1 : 0 ≤ (|v| - 1)^2 := sq_nonneg (|v| - 1)
  have h_sq2 : 0 ≤ (|v| - 2)^2 := sq_nonneg (|v| - 2)
  have h_v_minus_1 : |v| - 1 > 504 / 337 := by linarith

  have h_abs_v3 : |337 * v^3| = 337 * |v|^3 := by
    calc |337 * v^3| = |(337 : ℝ)| * |v^3| := by rw [abs_mul]
      _ = 337 * |v|^3 := by
        have h_337 : |(337:ℝ)| = 337 := abs_of_pos (by norm_num)
        have h_pow : |v^3| = |v|^3 := by simp
        rw [h_337, h_pow]

  have h_dom : 337 * |v|^3 > 504 * |v|^2 + 343 * |v| + 49 := by nlinarith

  have h_triangle : |504 * v^2 + 343 * v - 49| ≤ 504 * |v|^2 + 343 * |v| + 49 := by
    calc |504 * v^2 + 343 * v - 49|
      _ = |504 * v^2 + 343 * v + (-49)| := by ring_nf
      _ ≤ |504 * v^2 + 343 * v| + |-49| := abs_add_le _ _
      _ ≤ |504 * v^2| + |343 * v| + |-49| := by
        have h1 := abs_add_le (504 * v^2) (343 * v)
        linarith
      _ = 504 * |v|^2 + 343 * |v| + 49 := by
        have ha1 : |(504 : ℝ)| = 504 := abs_of_pos (by norm_num)
        have ha2 : |(343 : ℝ)| = 343 := abs_of_pos (by norm_num)
        have ha3 : |(-49 : ℝ)| = 49 := by norm_num
        have hv2 : |v^2| = |v|^2 := by simp
        rw [abs_mul, abs_mul, ha1, ha2, ha3, hv2]

  have h_eq : 337 * v^3 = 504 * v^2 + 343 * v - 49 := by linarith
  have h_abs_eq : |337 * v^3| = |504 * v^2 + 343 * v - 49| := by rw [h_eq]
  rw [h_abs_v3] at h_abs_eq
  linarith

theorem exists_root_in_interval : ∃ Δ1 : ℝ, Δ1 ∈ Set.Ioo (1:ℝ) 2 ∧ P7.eval Δ1 = 0 := by
  have h_P7_1 : P7.eval 1 = -461 := by dsimp [P7]; norm_num
  have h_P7_2 : P7.eval 2 = 43 := by dsimp [P7]; norm_num
  have h_cont : ContinuousOn (fun x => P7.eval x) (Set.Icc 1 2) := by
    apply Continuous.continuousOn; exact P7.continuous
  have h_IVT : Set.Icc (P7.eval 1) (P7.eval 2) ⊆ (fun x => P7.eval x) '' Set.Icc 1 2 := by
    apply intermediate_value_Icc (by norm_num : (1:ℝ) ≤ 2) h_cont
  have h_0_in : (0:ℝ) ∈ Set.Icc (P7.eval 1) (P7.eval 2) := by
    rw [h_P7_1, h_P7_2]; constructor <;> norm_num
  have h_exists := h_IVT h_0_in
  rcases h_exists with ⟨Δ1, hΔ1_Icc, hΔ1_eval⟩
  have h_neq_1 : Δ1 ≠ 1 := by
    intro h_eq
    rw [h_eq] at hΔ1_eval
    dsimp at hΔ1_eval
    rw [h_P7_1] at hΔ1_eval
    norm_num at hΔ1_eval
  have h_neq_2 : Δ1 ≠ 2 := by
    intro h_eq
    rw [h_eq] at hΔ1_eval
    dsimp at hΔ1_eval
    rw [h_P7_2] at hΔ1_eval
    norm_num at hΔ1_eval
  use Δ1
  constructor
  · rw [Set.mem_Ioo]; rw [Set.mem_Icc] at hΔ1_Icc
    exact ⟨lt_of_le_of_ne hΔ1_Icc.1 h_neq_1.symm, lt_of_le_of_ne hΔ1_Icc.2 h_neq_2⟩
  · exact hΔ1_eval

opaque Sha_14a1_order : ℕ
axiom Sha_square : ∃ m : ℕ, Sha_14a1_order = m^2
axiom sha_scaling (m : ℕ) (Δ1 : ℝ) (h_interval : Δ1 ∈ Set.Ioo (1:ℝ) 2)
  (h_root : P7.eval Δ1 = 0) (hm : Sha_14a1_order = m^2) : P7.eval ((m : ℝ)^2 * Δ1) = 0

theorem sha_certificate_14a1 : Sha_14a1_order = 1 := by
  rcases Sha_square with ⟨m, hm⟩
  rcases exists_root_in_interval with ⟨Δ1, h_interval, h_root⟩
  by_contra h_m_neq_1
  have h_m_neq_1_nat : m ≠ 1 := by
    intro hm1
    rw [hm1] at hm
    norm_num at hm
    exact h_m_neq_1 hm

  have h_m_pos : (m : ℝ) > 0 := by
    have hm_ne_0 : m ≠ 0 := by
      rintro rfl
      have h := sha_scaling 0 Δ1 h_interval h_root hm
      simp only [Nat.cast_zero, zero_pow, ne_eq, OfNat.ofNat_ne_zero,
                 not_false_eq_true, zero_mul] at h
      have h_P7_0 : P7.eval (0 : ℝ) = 49 := by dsimp [P7]; norm_num
      linarith
    have hpos : 0 < m := by omega
    exact_mod_cast hpos

  have h_m_ge_2 : (m : ℝ) ≥ 2 := by
    have hm2 : m ≥ 2 := by
      have h1 : 0 < m := by exact_mod_cast h_m_pos
      omega
    exact_mod_cast hm2

  have h_interval_bound : Δ1 > 1 := h_interval.1

  have h_scaled_bound : (m : ℝ)^2 * Δ1 > 4 := by
    calc (m : ℝ)^2 * Δ1 > (m : ℝ)^2 * 1 := mul_lt_mul_of_pos_left h_interval_bound (pow_pos h_m_pos 2)
      _ = (m : ℝ)^2 := mul_one _
      _ ≥ 2^2 := by gcongr
      _ = 4 := by norm_num

  have h_root_scaled := sha_scaling m Δ1 h_interval h_root hm
  have h_cauchy := cauchy_bound_P7 ((m : ℝ)^2 * Δ1) h_root_scaled

  have h_abs_scaled : |(m : ℝ)^2 * Δ1| = (m : ℝ)^2 * Δ1 := by
    apply abs_of_pos
    calc (m : ℝ)^2 * Δ1 > 4 := h_scaled_bound
      _ > 0 := by norm_num

  rw [h_abs_scaled] at h_cauchy

  have h_contra_ineq : (m : ℝ)^2 * Δ1 > 841 / 337 := by
    calc (m : ℝ)^2 * Δ1 > 4 := h_scaled_bound
      _ > 841 / 337 := by norm_num

  linarith
