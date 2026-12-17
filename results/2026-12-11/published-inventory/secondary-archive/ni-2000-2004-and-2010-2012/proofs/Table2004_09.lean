import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"7", "Collagen…", true, ["- rev. 200…"]⟩,
  ⟨"70", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"71", "Energy (…", false, []⟩,
  ⟨"72", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"73", "Litter (…", false, []⟩,
  ⟨"74", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"75", "Foyle Ar…", false, []⟩,
  ⟨"76", "Marketin…", true, ["- rev. SI …"]⟩,
  ⟨"77", "Route C5…", false, []⟩,
  ⟨"78", "Pharmacy…", false, []⟩,
  ⟨"79", "Guarante…", false, []⟩,
  ⟨"8", "Housing …", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 6 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Regs. 15…", "Regs. 16…", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 26 …", "Reg. 30 …", "Reg. 32 …", "Reg. 33 …", "Reg. 36 …", "Reg. 39 …", "Reg. 44 …", "Sch. 1 a…", "Sch. 1 m…", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…"]⟩,
  ⟨"80", "Social S…", false, []⟩,
  ⟨"81", "Social S…", false, []⟩,
  ⟨"82", "Social S…", false, []⟩,
  ⟨"83", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"84", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"85", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"87", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"89", "Road Tra…", false, []⟩,
  ⟨"9", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"90", "Loading …", false, []⟩,
  ⟨"91", "Travelli…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 13 …", "Sch. 1 a…", "Sch. 4 a…"]⟩,
  ⟨"92", "Optical …", false, ["Reg. 6 r…"]⟩,
  ⟨"93", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"94", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Road Rac…", true, []⟩,
  ⟨"98", "Road Rac…", true, []⟩,
  ⟨"99", "Food Saf…", false, ["Reg. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["7", "70", "71", "72", "73", "74", "75", "76", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "91", "92", "93", "94", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
