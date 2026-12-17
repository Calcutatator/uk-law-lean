import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def annualKeys : List String := ["434", "435", "436", "437", "438", "439", "44", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "45", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "46", "460", "461", "462", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]
private def citedKeys : List String := ["438", "441", "444", "450", "453", "67", "7", "79", "8", "81", "85", "96", "98", "99"]

example : strictlyIncreasing annualKeys = true ∧ strictlyIncreasing citedKeys = true := by decide +kernel
example : annualMembership annualKeys citedKeys = [true, true, true, true, true, true, true, true, true, true, true, true, true, true] := by decide +kernel
