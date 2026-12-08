import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

open Filter MeasureTheory Set Topology

/-- Bessel function of the first kind of order zero. -/
noncomputable def acostaBabbJ0 (x : ℝ) : ℝ :=
  ∑' k : ℕ, (-(x ^ 2) / 4) ^ k / (k.factorial : ℝ) ^ 2

/-- Bessel function of the first kind of order one. -/
noncomputable def acostaBabbJ1 (x : ℝ) : ℝ :=
  x / 2 * ∑' k : ℕ, (-(x ^ 2) / 4) ^ k /
    ((k.factorial : ℝ) * ((k + 1).factorial : ℝ))

/-- Positive zeros of J₀ in increasing order, indexed from one. -/
noncomputable def acostaBabbZero : ℕ → ℝ
  | 0 => 0
  | 1 => sInf {x : ℝ | 0 < x ∧ acostaBabbJ0 x = 0}
  | n + 2 => sInf {x : ℝ | 0 < x ∧ acostaBabbZero (n + 1) < x ∧ acostaBabbJ0 x = 0}

/-- Order-zero Bessel–Fourier coefficient, used at positive indices. -/
noncomputable def acostaBabbCoeff (f : ℝ → ℝ) (m : ℕ) : ℝ :=
  (2 / acostaBabbJ1 (acostaBabbZero m) ^ 2) *
    (∫ x in (0 : ℝ)..1, (x * f x) * acostaBabbJ0 (acostaBabbZero m * x))

/-- Acosta Babb, arXiv:2410.17681v1, §6, Conjecture 3.
The lower envelope is indexed by the retained subsequence. -/
def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℝ, (∀ m : ℕ, 0 < m → 0 ≤ a m) → Tendsto a atTop (𝓝 0) →
    ∃ f : ℝ → ℝ,
      IntegrableOn (fun x => x * f x) (Icc 0 1) ∧
      (∀ m : ℕ, 0 < m → 0 ≤ acostaBabbCoeff f m) ∧
      Tendsto (fun m => acostaBabbCoeff f m / Real.sqrt (acostaBabbZero m)) atTop (𝓝 0) ∧
      ((∀ m : ℕ, 0 < m →
          acostaBabbCoeff f (2 * m) = 0 ∧
          Real.sqrt (acostaBabbZero m) * a m ≤ acostaBabbCoeff f (2 * m + 1)) ∨
       ((∀ k : ℕ, acostaBabbCoeff f (2 * k + 1) = 0) ∧
        (∀ m : ℕ, 0 < m →
          Real.sqrt (acostaBabbZero m) * a m ≤ acostaBabbCoeff f (2 * m))))
