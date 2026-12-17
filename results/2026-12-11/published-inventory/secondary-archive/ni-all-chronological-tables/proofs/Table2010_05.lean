import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"281", "Fulton S…", false, []⟩,
  ⟨"282", "Parking …", false, []⟩,
  ⟨"283", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"284", "Parking …", false, ["Art. 4 a…", "Art. 11 …", "Art. 14 …", "Sch. 1 a…"]⟩,
  ⟨"285", "Register…", false, []⟩,
  ⟨"286", "Health a…", false, []⟩,
  ⟨"287", "Occupati…", false, []⟩,
  ⟨"288", "Health a…", false, []⟩,
  ⟨"289", "Voluntar…", false, ["Sch. 4 a…"]⟩,
  ⟨"29", "Ionising…", false, []⟩,
  ⟨"290", "Regulati…", false, []⟩,
  ⟨"291", "Regulati…", false, []⟩,
  ⟨"292", "Addition…", false, []⟩,
  ⟨"293", "Trunk Ro…", false, []⟩,
  ⟨"294", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"295", "Work and…", false, []⟩,
  ⟨"296", "Addition…", false, []⟩,
  ⟨"297", "Addition…", false, []⟩,
  ⟨"298", "Addition…", false, []⟩,
  ⟨"299", "Addition…", false, []⟩,
  ⟨"3", "The Rate…", false, []⟩,
  ⟨"30", "Safeguar…", false, ["Art. 6 r…", "Art. 9 r…", "Art. 11 …", "Art. 14 …", "Arts. 16…", "Art. 22 …", "Art. 24 …"]⟩,
  ⟨"300", "Addition…", false, ["Reg. 14 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Regs. 24…", "Reg. 32 …", "Regs. 33…"]⟩,
  ⟨"301", "Addition…", false, []⟩,
  ⟨"302", "Addition…", false, ["Reg. 2 a…"]⟩,
  ⟨"303", "Employme…", false, []⟩,
  ⟨"304", "Ordinary…", false, []⟩,
  ⟨"305", "Social S…", false, []⟩,
  ⟨"306", "Statutor…", false, []⟩,
  ⟨"307", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"308", "Welfare …", false, []⟩,
  ⟨"309", "Forestry…", false, []⟩,
  ⟨"31", "Safeguar…", false, []⟩,
  ⟨"310", "Foyle Ar…", false, []⟩,
  ⟨"311", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"312", "Employme…", false, ["Reg. 3 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"313", "The Road…", false, ["Art. 2 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"314", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"315", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"316", "Back Str…", false, []⟩
]
private def catalogueNumbers : List String := ["281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
