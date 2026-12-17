import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "One-way …", true, ["- rev. 200…"]⟩,
  ⟨"316", "One-Way …", false, []⟩,
  ⟨"317", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"318", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Health a…", false, []⟩,
  ⟨"32", "Motor Ve…", false, []⟩,
  ⟨"320", "Social S…", false, []⟩,
  ⟨"321", "Ozone De…", true, ["- rev. 201…"]⟩,
  ⟨"322", "Knockrum…", false, []⟩,
  ⟨"323", "Killaney…", false, []⟩,
  ⟨"324", "Kernan G…", false, []⟩,
  ⟨"325", "Steps Ro…", false, []⟩,
  ⟨"326", "Markvill…", false, []⟩,
  ⟨"327", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"328", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"329", "Educatio…", false, []⟩,
  ⟨"33", "Insolven…", false, ["Appl. wi…", "Pt. 2 re…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"330", "Seed Pot…", false, []⟩,
  ⟨"331", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"332", "Special …", false, []⟩,
  ⟨"333", "Travelli…", false, []⟩,
  ⟨"334", "Misuse o…", false, ["Reg. 8 r…"]⟩,
  ⟨"335", "Agricult…", false, ["Regs. 4 …"]⟩,
  ⟨"336", "Adoption…", false, []⟩,
  ⟨"337", "Removal,…", false, []⟩,
  ⟨"338", "Penalty …", false, ["Reg. 2 a…"]⟩,
  ⟨"339", "Immobili…", false, []⟩,
  ⟨"34", "Drainage…", true, ["- rev. 201…"]⟩,
  ⟨"340", "Gangmast…", true, ["- rev. 201…"]⟩,
  ⟨"341", "Regulati…", false, []⟩,
  ⟨"342", "Care Tri…", false, []⟩,
  ⟨"343", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"344", "Work and…", false, []⟩,
  ⟨"345", "Radioact…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 s…", "Reg. 7 a…", "Reg. 7 s…"]⟩,
  ⟨"346", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"347", "Traffic …", false, []⟩,
  ⟨"348", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"349", "Fergrove…", false, []⟩,
  ⟨"35", "Measurin…", true, ["- rev. 200…"]⟩,
  ⟨"350", "Prohibit…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

