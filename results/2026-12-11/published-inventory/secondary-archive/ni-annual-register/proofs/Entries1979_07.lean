import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"352", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"353", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"354", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"355", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"356", "Prohibit…", false, []⟩,
  ⟨"357", "Agricult…", false, []⟩,
  ⟨"358", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"359", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"360", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Child Be…", false, []⟩,
  ⟨"362", "‘Pelican…", true, ["- rev. 198…"]⟩,
  ⟨"363", "Local", true, []⟩,
  ⟨"364", "Chronica…", false, []⟩,
  ⟨"365", "Disabled…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Medicine…", false, []⟩,
  ⟨"367", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"368", "Local", true, []⟩,
  ⟨"369", "Local", true, []⟩,
  ⟨"37", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"370", "Local", true, []⟩,
  ⟨"371", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"373", "Legal Ad…", true, ["- rev. SI …"]⟩,
  ⟨"374", "Rabies V…", true, ["- rev. 199…"]⟩,
  ⟨"375", "Local", true, []⟩,
  ⟨"376", "Agricult…", false, []⟩,
  ⟨"377", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"378", "Boiler E…", true, ["- rev. 198…"]⟩,
  ⟨"379", "Housing …", false, []⟩,
  ⟨"38", "One-Way …", false, ["Am. - 19…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"380", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"381", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"382", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"383", "Local", true, []⟩,
  ⟨"384", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"385", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"386", "Traffic …", false, ["Am. and …", "Reg. 3 r…", "Reg. 4 a…", "Reg. 11 …", "Reg. 11A…", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Regs. 19…", "Regs. 22…", "Sch. 1 a…"]⟩,
  ⟨"387", "Firemen'…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

