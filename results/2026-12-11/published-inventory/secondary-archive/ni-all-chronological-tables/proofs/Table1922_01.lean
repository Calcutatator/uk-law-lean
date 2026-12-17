import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := none
private def catalogueNumbers : List String := ["61", "62", "63", "64", "66", "67", "68", "69", "7", "70", "71", "73", "74", "75", "76", "77", "78", "79", "8", "80", "85", "86", "87", "9"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing, .yearMissing] := by decide +kernel
