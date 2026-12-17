import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "State Pe…", false, ["Pt. 1A i…", "Pt. 6 ad…", "Pt. 7 ad…", "Pt. 8 ad…", "Reg. 1 a…", "Reg. 1A …", "Reg. 6 a…", "Reg. 11 …", "Reg. 12A…", "Reg. 21 …", "Reg. 30 …", "Reg. 32 …", "Reg. 35 …", "Reg. 37 …"]⟩,
  ⟨"316", "Parking …", false, ["Art. 4 a…", "Art. 5 a…", "Art. 6 a…", "Art. 12 …", "Sch. 1 a…"]⟩,
  ⟨"317", "Parking …", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"318", "Common A…", true, ["- rev. 202…"]⟩,
  ⟨"319", "Pensions…", false, []⟩,
  ⟨"32", "Valuatio…", true, ["- rev. 202…"]⟩,
  ⟨"320", "Justice …", false, []⟩,
  ⟨"321", "Country …", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"322", "Tubercul…", false, []⟩,
  ⟨"323", "Road Rac…", true, []⟩,
  ⟨"324", "Justice …", false, []⟩,
  ⟨"325", "Control …", false, ["Reg. 2 a…", "Reg. 17 …", "Reg. 20 …", "Reg. 23 …", "Reg. 26 …", "Reg. 28 …", "Sch. 4 a…", "Sch. 5 r…"]⟩,
  ⟨"326", "Rural De…", false, ["Reg. 9 a…"]⟩,
  ⟨"327", "Local Go…", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"328", "Unfunded…", false, []⟩,
  ⟨"329", "Pensions…", false, []⟩,
  ⟨"33", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"330", "Disclosu…", false, ["Reg. 3 s…"]⟩,
  ⟨"331", "State Pe…", false, []⟩,
  ⟨"332", "Animal B…", false, ["Reg. 12 …", "Sch. am.…"]⟩,
  ⟨"333", "Disabili…", false, []⟩,
  ⟨"334", "Roads (S…", false, []⟩,
  ⟨"335", "Parking …", false, []⟩,
  ⟨"336", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"337", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"338", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"339", "Genetica…", false, ["Reg. 3 a…", "Reg. 27 …", "Reg. 33A…", "Sch. 3 a…"]⟩,
  ⟨"34", "Social S…", false, []⟩,
  ⟨"340", "Brucello…", false, []⟩,
  ⟨"341", "General …", false, []⟩,
  ⟨"342", "Glebe Wa…", false, []⟩,
  ⟨"343", "Parking …", false, []⟩,
  ⟨"344", "Planning…", false, ["Reg. 2 a…", "Regs. 5,…", "Reg. 6 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …"]⟩,
  ⟨"345", "Sexual O…", true, ["- rev. 201…"]⟩,
  ⟨"346", "Renewabl…", false, []⟩,
  ⟨"347", "Superann…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Public S…", true, ["- rev. 201…"]⟩,
  ⟨"349", "Road Tra…", false, []⟩,
  ⟨"35", "Educatio…", false, []⟩,
  ⟨"350", "Police A…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

