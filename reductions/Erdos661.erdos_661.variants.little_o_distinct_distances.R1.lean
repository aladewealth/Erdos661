import FormalConjectures.ErdosProblems.«661»

/-!
# Conditional reduction for Erdős Problem 661

This file proves only `H1 → H2 → target` by little-o transitivity.
Neither hypothesis is proved here, and the original Problem 661 theorem remains open.
The current H2 is formally sufficient for the implication but directionally problematic
relative to the known square-grid upper-bound scale.
-/

-- Reduction Erdos661.erdos_661.variants.little_o_distinct_distances.R1 of Erdős Problem 661 — little o distinct distances
-- Credit: @aladewealth
-- Each H becomes its own step once this file is accepted. Proving all of them closes the problem.

namespace OMA.R_Erdos661_erdos_661_variants_little_o_distinct_distances_R1

open Filter

def H1 : Prop :=
  (fun n : ℕ => (Erdos661.minimalCrossDistances (EuclideanSpace ℝ (Fin 2)) n : ℝ)) =o[atTop]
    (fun n => (n : ℝ) / (n : ℝ).log.sqrt)

def H2 : Prop :=
  (fun n : ℕ => (n : ℝ) / (n : ℝ).log.sqrt) =o[atTop]
    (fun n : ℕ => (minimalDistinctDistances (EuclideanSpace ℝ (Fin 2)) (2 * n) : ℝ))

theorem main : H1 → H2 → type_of% @Erdos661.erdos_661.variants.little_o_distinct_distances := by
  intro h1 h2
  change (fun n : ℕ => (Erdos661.minimalCrossDistances (EuclideanSpace ℝ (Fin 2)) n : ℝ)) =o[atTop]
    (fun n : ℕ => (n : ℝ) / (n : ℝ).log.sqrt) at h1
  change (fun n : ℕ => (n : ℝ) / (n : ℝ).log.sqrt) =o[atTop]
    (fun n : ℕ => (minimalDistinctDistances (EuclideanSpace ℝ (Fin 2)) (2 * n) : ℝ)) at h2
  exact h1.trans h2

end OMA.R_Erdos661_erdos_661_variants_little_o_distinct_distances_R1
