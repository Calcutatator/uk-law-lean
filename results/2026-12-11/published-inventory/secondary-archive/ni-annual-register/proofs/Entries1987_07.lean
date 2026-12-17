import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"352", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"353", "One-Way …", false, []⟩,
  ⟨"354", "Upper Mi…", false, []⟩,
  ⟨"355", "Charlemo…", false, []⟩,
  ⟨"356", "Wheatfie…", false, []⟩,
  ⟨"357", "Milk (Ce…", true, ["- rev. 200…"]⟩,
  ⟨"358", "Control …", false, []⟩,
  ⟨"359", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"360", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Island S…", false, []⟩,
  ⟨"362", "Moyard C…", false, []⟩,
  ⟨"363", "Route A2…", false, []⟩,
  ⟨"364", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"365", "Licensin…", false, []⟩,
  ⟨"366", "Motor Ve…", false, []⟩,
  ⟨"367", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"368", "Mayo Str…", false, []⟩,
  ⟨"369", "Meadowva…", false, []⟩,
  ⟨"37", "Companie…", false, []⟩,
  ⟨"370", "Route DR…", false, []⟩,
  ⟨"371", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"372", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"373", "Welfare …", false, []⟩,
  ⟨"374", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Blood Te…", false, []⟩,
  ⟨"376", "Agricult…", false, []⟩,
  ⟨"377", "Old Rout…", false, []⟩,
  ⟨"378", "Administ…", false, []⟩,
  ⟨"379", "Royal Ul…", false, []⟩,
  ⟨"38", "Food (Re…", false, ["Sch. 1 r…"]⟩,
  ⟨"380", "Ulster S…", false, []⟩,
  ⟨"381", "Pig Impr…", true, ["- rev. 199…"]⟩,
  ⟨"382", "Industri…", false, []⟩,
  ⟨"383", "European…", false, ["Reg. 3 a…", "Regs. 10…", "Reg. 14 …", "Sch. 1A …"]⟩,
  ⟨"384", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"385", "Teachers…", false, ["Regs. 3,…"]⟩,
  ⟨"386", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Social S…", false, []⟩,
  ⟨"388", "Traffic …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "351" "352" = .lt := by decide +kernel

