import CollatzCycles

open Collatz
-- Framework
#print axioms collatzConj_iff_TConj
#print axioms TConj_iff_descent
#print axioms collatzConj_iff_descent
#print axioms exists_min_counterexample
#print axioms minCounterexample_never_descends
-- Sieve
#print axioms descends_of_check
#print axioms minCounterexample_mod_survivor
#print axioms survivors_4
-- Verification
#print axioms verified_2_10
#print axioms verified_2_17
-- Cycles
#print axioms cycle_bounds
#print axioms cycle_trivial_of_check
#print axioms checkK_of_checkB
#print axioms trivial_cycle
#print axioms five_cycle
-- Kernel headline
#print axioms survivors_count_kernel
#print axioms minCounterexample_kernel
#print axioms minCounterexample_mod16
#print axioms no_nontrivial_cycle_970
-- Native headline (flagged)
#print axioms verified_2_24
#print axioms survivors_count_native
#print axioms minCounterexample_native
#print axioms no_nontrivial_cycle_12275
#print axioms no_nontrivial_cycle_barina
