import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"61", "Magistra…", false, []⟩,
  ⟨"62", "Rules of…", false, []⟩,
  ⟨"63", "Seed Pot…", false, []⟩,
  ⟨"64", "Family P…", false, []⟩,
  ⟨"65", "County C…", false, ["Art. 2 r…"]⟩,
  ⟨"66", "Social S…", false, []⟩,
  ⟨"67", "Pneumoco…", false, []⟩,
  ⟨"68", "Mesothel…", false, []⟩,
  ⟨"69", "City of …", false, []⟩,
  ⟨"7", "Public H…", false, []⟩,
  ⟨"70", "Student …", false, []⟩,
  ⟨"71", "Zoonoses…", false, ["Reg. 2 a…", "Sch. sub…"]⟩,
  ⟨"72", "Rates (R…", false, []⟩,
  ⟨"73", "Rates (I…", false, []⟩,
  ⟨"74", "Trunk Ro…", false, []⟩,
  ⟨"75", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"76", "Employme…", false, ["Reg. 3 a…"]⟩,
  ⟨"77", "Marine L…", false, []⟩,
  ⟨"78", "Marine L…", false, ["Regs. mo…", "Art. 3 a…", "Art. 5 a…", "Art. 12 …", "Art. 13 …", "Art. 15 …", "Art. 17 …", "Arts. 17…", "Art. 19 …", "Art. 20 …", "Art. 21 …", "Art. 21A…", "Art. 24A…", "Arts. 25…", "Art. 27A…", "Art. 29 …", "Art. 34 …"]⟩,
  ⟨"79", "Marine L…", false, []⟩,
  ⟨"8", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"80", "Marine L…", false, []⟩,
  ⟨"81", "Marine L…", false, []⟩,
  ⟨"82", "Whole of…", false, []⟩,
  ⟨"83", "Parking …", false, ["Art. 2 r…", "Schs. 1-…"]⟩,
  ⟨"84", "Cycle La…", false, []⟩,
  ⟨"85", "One-Way …", false, []⟩,
  ⟨"86", "Misuse o…", false, []⟩,
  ⟨"87", "Parking …", false, ["Art. 2 r…"]⟩,
  ⟨"88", "Parking …", false, ["Art. 2, …"]⟩,
  ⟨"89", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"9", "Biomass …", false, []⟩,
  ⟨"90", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"91", "Rate Rel…", false, []⟩,
  ⟨"92", "Rate Rel…", false, []⟩,
  ⟨"93", "Loading …", false, []⟩,
  ⟨"94", "Road Veh…", false, []⟩,
  ⟨"95", "Energy (…", false, []⟩,
  ⟨"96", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"97", "Seed Pot…", false, []⟩
]
private def catalogueNumbers : List String := ["61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
