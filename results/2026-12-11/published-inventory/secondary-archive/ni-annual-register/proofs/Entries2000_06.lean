import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Royal Ul…", true, ["- rev. 201…"]⟩,
  ⟨"316", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"317", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"318", "Royal Ul…", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 31 …"]⟩,
  ⟨"319", "Royal Ul…", false, ["Regs. ap…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 4 r…"]⟩,
  ⟨"32", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Royal Ul…", true, ["- rev. 201…"]⟩,
  ⟨"321", "Social F…", false, []⟩,
  ⟨"322", "Disabled…", false, []⟩,
  ⟨"323", "Airfield…", false, []⟩,
  ⟨"324", "Statutor…", false, ["Reg. 3 r…"]⟩,
  ⟨"325", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"326", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"327", "Bus Perm…", false, []⟩,
  ⟨"328", "Public S…", false, []⟩,
  ⟨"329", "Family P…", false, []⟩,
  ⟨"33", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Route U1…", false, []⟩,
  ⟨"331", "Motor Ve…", false, ["Reg. 3 a…"]⟩,
  ⟨"332", "", false, ["Welfare …", "", "Art. 3 a…"]⟩,
  ⟨"333", "Rates Re…", false, ["- rev. wit…"]⟩,
  ⟨"334", "", false, ["Flags (2…"]⟩,
  ⟨"335", "Pension …", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"336", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"337", "Torrens …", false, []⟩,
  ⟨"338", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"339", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"340", "Social F…", false, []⟩,
  ⟨"341", "Health a…", false, []⟩,
  ⟨"342", "New Valu…", false, []⟩,
  ⟨"343", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"344", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"345", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"346", "Common A…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"347", "Flags Re…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Sch. am.…"]⟩,
  ⟨"348", "Medicine…", false, []⟩,
  ⟨"349", "Personal…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 r…", "Reg. 5A …", "Reg. 5 a…", "Reg. 5 s…", "Reg. 6 r…"]⟩,
  ⟨"35", "Planning…", false, []⟩,
  ⟨"350", "Jobseeke…", false, ["Sch. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

