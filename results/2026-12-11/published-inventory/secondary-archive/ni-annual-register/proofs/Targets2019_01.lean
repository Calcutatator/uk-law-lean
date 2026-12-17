import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def annualKeys : List String := ["7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81"]
private def citedKeys : List String := ["72", "73", "81"]

example : strictlyIncreasing annualKeys = true ∧ strictlyIncreasing citedKeys = true := by decide +kernel
example : annualMembership annualKeys citedKeys = [true, true, true] := by decide +kernel
