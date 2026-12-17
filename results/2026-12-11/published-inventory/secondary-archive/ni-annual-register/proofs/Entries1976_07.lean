import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"352", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"353", "Employme…", false, []⟩,
  ⟨"354", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"355", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"356", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Soft Dri…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 4 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 8 a…", "Reg. 13 …", "Reg. 16 …", "Reg. 17 …", "Sch. 1 r…", "Schs. 2,…"]⟩,
  ⟨"358", "Local", true, []⟩,
  ⟨"359", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Medicine…", true, ["- rev. SI …"]⟩,
  ⟨"360", "Local", true, []⟩,
  ⟨"361", "Roads (T…", true, ["- expired"]⟩,
  ⟨"362", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"364", "No Recor…", true, []⟩,
  ⟨"365", "County C…", false, []⟩,
  ⟨"366", "County C…", false, []⟩,
  ⟨"367", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"369", "Explosiv…", false, ["Regs. 7,…", "Appl. wi…"]⟩,
  ⟨"37", "Medicine…", false, []⟩,
  ⟨"370", "Medicine…", false, []⟩,
  ⟨"371", "Street T…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Local", true, []⟩,
  ⟨"373", "Local", true, []⟩,
  ⟨"374", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Carriage…", false, ["Reg. 2 s…", "Reg. 2 a…"]⟩,
  ⟨"376", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"377", "Meat Shi…", false, []⟩,
  ⟨"378", "Crystice…", true, ["- rev. 198…"]⟩,
  ⟨"379", "Slaughte…", false, ["Sch. 2 s…"]⟩,
  ⟨"38", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"380", "Pigs Mar…", false, []⟩,
  ⟨"381", "Local", true, []⟩,
  ⟨"382", "Colourin…", true, ["- rev. 199…"]⟩,
  ⟨"383", "Sheep He…", false, []⟩,
  ⟨"384", "Housing …", false, []⟩,
  ⟨"385", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"386", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"387", "Honey Re…", true, ["- rev. 200…"]⟩,
  ⟨"388", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel

example : compare "351" "352" = .lt := by decide +kernel

