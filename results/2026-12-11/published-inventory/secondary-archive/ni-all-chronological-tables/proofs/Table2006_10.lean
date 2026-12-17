import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"72", "Social S…", false, []⟩,
  ⟨"73", "Taxis (E…", true, ["- rev. 200…"]⟩,
  ⟨"74", "Public S…", false, []⟩,
  ⟨"75", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"76", "Credit U…", true, ["- rev. SI2…"]⟩,
  ⟨"77", "Credit U…", true, ["- rev. SI2…"]⟩,
  ⟨"78", "Credit U…", true, ["- rev. SI2…"]⟩,
  ⟨"79", "Legal Ai…", false, []⟩,
  ⟨"8", "Hulls La…", false, []⟩,
  ⟨"80", "Legal Ai…", false, []⟩,
  ⟨"81", "Organic …", false, []⟩,
  ⟨"82", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"83", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"84", "Occupati…", false, []⟩,
  ⟨"85", "Occupati…", false, ["Reg. 3 a…", "Reg. 9 a…", "Reg. 11 …"]⟩,
  ⟨"86", "Informat…", false, []⟩,
  ⟨"87", "Pneumoco…", false, []⟩,
  ⟨"88", "Road Rac…", true, []⟩,
  ⟨"89", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"9", "Donegal …", false, []⟩,
  ⟨"90", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"91", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"92", "Pension …", false, []⟩,
  ⟨"93", "Companie…", false, []⟩,
  ⟨"94", "Companie…", false, []⟩,
  ⟨"95", "Pensions…", false, []⟩,
  ⟨"96", "Social S…", false, ["Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"97", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"98", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"99", "One-Way …", false, []⟩
]
private def catalogueNumbers : List String := ["72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
