import ResearchEvaluation
import Lean.Elab.Command
import Lean.Util.CollectAxioms

/-!
# Axiom audit

Lean checks every proof when the project is built. This file adds one more check: that no proof
was left unfinished and no axiom was added. Building it fails unless every declaration in
`ResearchEvaluation` depends only on Lean's three standard axioms, `propext`, `Classical.choice`
and `Quot.sound`. An unfinished proof (`sorry`) would show up here as the axiom `sorryAx`.

The file contains no mathematics. Part 1 runs the check over every declaration. Part 2 prints the
axioms of each theorem the write-up names, so they appear in the build log.
-/

open Lean Elab Command

/-- `#assert_standard_axioms` fails unless every declaration in a module named
`ResearchEvaluation.*` depends only on `propext`, `Classical.choice` and `Quot.sound`. -/
elab "#assert_standard_axioms" : command => do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  -- Collect every declaration that comes from a module of this project.
  let names := env.constants.fold (init := (#[] : Array Name)) fun acc name _ =>
    match env.getModuleIdxFor? name with
    | some idx =>
      if (`ResearchEvaluation).isPrefixOf env.header.moduleNames[idx.toNat]! then acc.push name
      else acc
    | none => acc
  -- Ask Lean which axioms each one depends on, and keep any that are not allowed.
  let mut bad : Array MessageData := #[]
  for name in names do
    let axioms ← liftCoreM <| collectAxioms name
    let extra := axioms.filter fun a => !allowed.contains a
    unless extra.isEmpty do
      bad := bad.push m!"{name} depends on {extra.toList}"
  if names.isEmpty then
    throwError "axiom audit: found no declaration to check"
  unless bad.isEmpty do
    throwError "axiom audit failed:\n{MessageData.joinSep bad.toList "\n"}"
  logInfo m!"axiom audit: {names.size} declarations checked, all depend only on {allowed}"

/-! ### Part 1: every declaration of the project -/

#assert_standard_axioms

/-! ### Part 2: the theorems the write-up names -/

open ResearchEvaluation

-- A credential is worth what it costs to fake.
#print axioms credibility_antitone
#print axioms more_imitators_lower_value
#print axioms value_without_skilled
#print axioms value_without_imitators
#print axioms more_prize_more_imitators
#print axioms imitation_pays_below
#print axioms imitation_loses_above
#print axioms value_eq_fake_cost
#print axioms credibility_eq_cost_over_prize
#print axioms deterring_count_costs_skilled
#print axioms exam_deters_iff
#print axioms exam_credential_value
#print axioms exam_attempt_gains_nothing
#print axioms learning_beats_guessing
#print axioms costly_learner_guesses
#print axioms prefers_learning_iff
#print axioms learning_beats_guessing_with_failures
#print axioms protected_prize_grows

-- Human attention sets the pace.
#print axioms speedup_lt_cap
#print axioms lower_share_higher_cap
#print axioms speedup_tendsto_cap
#print axioms speedup_both_lt_cap
#print axioms humanShare_strictMono
#print axioms humanShare_tendsto_one
#print axioms resultsBought_le_cap
#print axioms humanPay_le_budget
#print axioms humanPay_antitone_in_compute
#print axioms humanPay_strictAnti_in_compute
#print axioms humanPay_free_compute
#print axioms results_gain_le
#print axioms humanHours_ratio
#print axioms humanHours_kept_iff
#print axioms humanHours_kept_iff_shortened
#print axioms shortened_steps_raise_threshold

-- Scoring a bet.
#print axioms brier_gap
#print axioms honest_is_best
#print axioms honest_is_uniquely_best
#print axioms beats_consensus_iff_closer
#print axioms credit_eq
#print axioms credit_pos_iff
#print axioms credit_copy_zero
#print axioms credit_honest
#print axioms credit_le_honest
#print axioms credit_le_zero_of_true_baseline

-- Where expertise still pays.
#print axioms edge_replace_zero
#print axioms edge_replace_antitone
#print axioms edge_multiply
#print axioms edge_multiply_strictMono

-- What "can be trusted" amounts to (second pass).
#print axioms check_helps_iff
#print axioms errorAfterCheck_mono_miss
#print axioms errorAfterCheck_no_miss
#print axioms miss_rate_needed_iff
#print axioms same_share_from_different_checks
#print axioms second_check_helps_iff
#print axioms second_check_copy
#print axioms fewer_shared_misses_lower_error
#print axioms clean_run_le_exp
#print axioms rule_of_three
#print axioms rule_of_three_imperfect_audit
#print axioms too_few_audits
#print axioms signature_pays_iff
#print axioms signature_line_rises
#print axioms signature_line_rises_with_cost
#print axioms signature_never_pays_without_errors
#print axioms signature_without_checking_never_pays

-- Does cheaper research buy more of it? (second pass)
#print axioms spending_eq
#print axioms resultsDemanded_fixed
#print axioms spending_falls
#print axioms spending_kept
#print axioms spending_rises
#print axioms spending_rises_iff
#print axioms below_proportional_of_outlay_kept_above_base
#print axioms humanHours_rise_iff
#print axioms humanHours_kept
#print axioms humanHours_fall
#print axioms hoursAtCost_rise_iff
#print axioms hoursAtCost_rise_of_cheaper
#print axioms pay_eq_share_mul_spending
#print axioms pay_not_rise
#print axioms pay_not_rise_from_full_share
#print axioms share_rises_iff
