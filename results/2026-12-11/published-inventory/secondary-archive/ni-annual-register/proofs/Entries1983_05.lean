import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Material…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Local", true, []⟩,
  ⟨"281", "Local", true, []⟩,
  ⟨"282", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"283", "Local", true, []⟩,
  ⟨"284", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"285", "Secure T…", true, ["- rev. 201…"]⟩,
  ⟨"286", "Packagin…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Locomoti…", true, ["- rev. 201…"]⟩,
  ⟨"288", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Pensions…", false, []⟩,
  ⟨"29", "Legal Ad…", false, []⟩,
  ⟨"290", "Suppleme…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"291", "Suppleme…", false, ["Reg. 3 r…"]⟩,
  ⟨"292", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"293", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"294", "Local", true, []⟩,
  ⟨"295", "Motor Ve…", false, []⟩,
  ⟨"296", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Calf Pre…", false, []⟩,
  ⟨"30", "Local Go…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Regs. 6,…", "Reg. 8 a…", "Regs. 9,…", "Reg. 11 …", "Regs. 15…", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 i…"]⟩,
  ⟨"300", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"301", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Weights …", false, []⟩,
  ⟨"303", "Housing …", false, []⟩,
  ⟨"304", "Housing …", false, []⟩,
  ⟨"305", "Royal Ul…", false, []⟩,
  ⟨"306", "Ulster S…", false, []⟩,
  ⟨"307", "Welfare …", false, []⟩,
  ⟨"308", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"309", "Welfare …", false, []⟩,
  ⟨"31", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"310", "Bankrupt…", false, ["Arrangem…", "Rule 38A…", "Rules 51…", "Rule 78 …", "Rules 93…", "Rule 158…", "Rules 16…", "Rule 210…", "Appendix…", "Forms 26…", "Form 130…"]⟩,
  ⟨"311", "Prohibit…", false, []⟩,
  ⟨"312", "Not prin…", true, []⟩,
  ⟨"313", "Voluntar…", true, ["- rev. 199…"]⟩,
  ⟨"314", "Companie…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

