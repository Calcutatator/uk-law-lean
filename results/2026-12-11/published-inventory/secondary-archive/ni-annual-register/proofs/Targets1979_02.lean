import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def annualKeys : List String := ["453", "454", "455", "456", "457", "458", "459", "46", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "47", "470", "471", "472", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93"]
private def citedKeys : List String := ["454", "459", "463", "466", "48", "5", "50", "51", "52", "53", "57", "64", "72", "73", "8", "80", "84", "87", "90", "91", "93"]

example : strictlyIncreasing annualKeys = true ∧ strictlyIncreasing citedKeys = true := by decide +kernel
example : annualMembership annualKeys citedKeys = [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true] := by decide +kernel
