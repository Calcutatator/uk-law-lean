import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Church S…", false, []⟩,
  ⟨"352", "Route A1…", false, []⟩,
  ⟨"353", "Glenbush…", false, []⟩,
  ⟨"354", "Route B3…", false, []⟩,
  ⟨"355", "Caldwell…", false, []⟩,
  ⟨"356", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"357", "Traffic …", false, []⟩,
  ⟨"358", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"359", "Prohibit…", false, []⟩,
  ⟨"36", "Statutor…", true, ["- rev. 200…"]⟩,
  ⟨"360", "Control …", false, []⟩,
  ⟨"361", "Control …", false, []⟩,
  ⟨"362", "Suckler …", false, []⟩,
  ⟨"363", "Beef Spe…", false, ["Reg. 2 a…", "Reg. 5 a…", "Regs. 5 …"]⟩,
  ⟨"364", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"365", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"366", "Public S…", false, []⟩,
  ⟨"367", "Health a…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "Regs. 2C…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 19A…", "Reg. 19B…", "Reg. 22A…", "Reg. 22B…", "Reg. 23 …"]⟩,
  ⟨"368", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"369", "Police T…", false, ["Pt. 1A a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "Reg. 3 s…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 14 …", "Reg. 20 …", "Reg. 25 …"]⟩,
  ⟨"37", "Industri…", false, []⟩,
  ⟨"370", "Optical …", false, ["Regs. 7 …"]⟩,
  ⟨"371", "Prohibit…", false, []⟩,
  ⟨"372", "Road Veh…", false, []⟩,
  ⟨"373", "Social F…", false, []⟩,
  ⟨"374", "General …", true, ["- rev. 200…"]⟩,
  ⟨"375", "Road Tra…", false, []⟩,
  ⟨"376", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"378", "Renderin…", false, []⟩,
  ⟨"379", "Strangfo…", false, []⟩,
  ⟨"38", "Recognit…", false, ["Art. 2 s…", "Art. 4 s…"]⟩,
  ⟨"380", "Route B1…", false, []⟩,
  ⟨"381", "Route DR…", false, []⟩,
  ⟨"382", "Rowland …", false, []⟩,
  ⟨"383", "Route C1…", false, []⟩,
  ⟨"384", "Lindenwo…", false, []⟩,
  ⟨"385", "Route A2…", false, []⟩,
  ⟨"386", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"387", "Carriage…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

