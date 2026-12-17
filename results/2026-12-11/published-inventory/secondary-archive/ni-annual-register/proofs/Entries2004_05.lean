import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Superann…", false, []⟩,
  ⟨"280", "Environm…", false, ["Pt. 3 ex…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"281", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"282", "One-Way …", false, []⟩,
  ⟨"283", "Prohibit…", false, []⟩,
  ⟨"284", "Bush Roa…", false, []⟩,
  ⟨"285", "Balnamor…", false, []⟩,
  ⟨"286", "Larne Ro…", false, []⟩,
  ⟨"287", "Lakeview…", false, []⟩,
  ⟨"288", "Circular…", false, []⟩,
  ⟨"289", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Superann…", false, []⟩,
  ⟨"290", "Food Saf…", false, []⟩,
  ⟨"291", "Back Str…", false, []⟩,
  ⟨"292", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"293", "One-Way …", false, []⟩,
  ⟨"294", "Level Cr…", false, []⟩,
  ⟨"295", "Level Cr…", false, []⟩,
  ⟨"296", "Back to …", false, []⟩,
  ⟨"297", "Landfill…", false, ["Mod. - 2…"]⟩,
  ⟨"298", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"299", "Magistra…", false, []⟩,
  ⟨"3", "Police S…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 15A…", "Reg. 15B…", "Reg. 17 …", "Reg. 20 …"]⟩,
  ⟨"30", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"300", "Social S…", false, ["Reg. 1 a…", "Regs. 2,…", "Regs. 4,…"]⟩,
  ⟨"301", "Justice …", false, []⟩,
  ⟨"302", "Marketin…", false, []⟩,
  ⟨"303", "Pedestri…", false, []⟩,
  ⟨"304", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"305", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"306", "Limited …", false, []⟩,
  ⟨"307", "Limited …", false, ["Appl. wi…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 h…", "Reg. 4 r…", "Reg. 5 a…", "Regs. 6 …", "Reg. 10 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"308", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"309", "Non-Dome…", true, ["- rev. 201…"]⟩,
  ⟨"31", "Police S…", false, []⟩,
  ⟨"310", "Children…", false, []⟩,
  ⟨"311", "Declarat…", false, []⟩,
  ⟨"312", "Home Los…", false, []⟩,
  ⟨"313", "Grammar …", true, ["- rev. 200…"]⟩,
  ⟨"314", "Companie…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

