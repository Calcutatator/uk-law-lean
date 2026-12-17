import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def annualKeys : List String := ["83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98"]
private def citedKeys : List String := ["87", "89", "9", "90", "94", "95", "98"]

example : strictlyIncreasing annualKeys = true ∧ strictlyIncreasing citedKeys = true := by decide +kernel
example : annualMembership annualKeys citedKeys = [true, true, true, true, true, true, true] := by decide +kernel
