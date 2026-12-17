import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := none
private def catalogueNumbers : List String := ["1", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "2", "24", "28", "3", "30", "31", "32", "33", "34", "35", "36", "37", "39", "4", "40", "41", "42", "47", "48", "49", "5", "50", "52", "53", "55", "56", "58", "6", "60", "61", "62", "63", "64", "66", "67", "68", "69", "7", "70", "71", "73", "74", "75", "76", "77", "78", "79", "8", "80", "85", "86", "87", "9"]

example : readings table catalogueNumbers = [.yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing] := by decide +kernel
