import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def annualKeys : List String := ["364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "39", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "42", "43", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94"]
private def citedKeys : List String := ["364", "371", "375", "378", "38", "383", "384", "385", "388", "389", "391", "40", "47", "63", "66", "70", "72", "73", "75", "77", "80", "81", "91", "93", "94"]

example : strictlyIncreasing annualKeys = true ∧ strictlyIncreasing citedKeys = true := by decide +kernel
example : annualMembership annualKeys citedKeys = [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true] := by decide +kernel
