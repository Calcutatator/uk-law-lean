import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"352", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Social S…", false, []⟩,
  ⟨"354", "Occupati…", false, []⟩,
  ⟨"355", "Industri…", false, []⟩,
  ⟨"356", "Social S…", false, []⟩,
  ⟨"357", "Water (T…", false, []⟩,
  ⟨"358", "Roads (T…", true, []⟩,
  ⟨"359", "Roads (T…", true, []⟩,
  ⟨"36", "Former R…", false, []⟩,
  ⟨"360", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"361", "Former R…", false, []⟩,
  ⟨"362", "General …", true, ["- rev. 199…"]⟩,
  ⟨"363", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"364", "Social S…", false, ["Regs. 3 …"]⟩,
  ⟨"365", "Income S…", false, ["Reg. 3 r…", "Regs. 4,…", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"366", "Family C…", false, []⟩,
  ⟨"367", "Loughmon…", false, []⟩,
  ⟨"368", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"369", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"37", "Springhi…", false, []⟩,
  ⟨"370", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"371", "Income S…", false, []⟩,
  ⟨"372", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"373", "Social S…", false, ["Reg. 5 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"374", "Drumgor …", false, []⟩,
  ⟨"375", "Trunk Ro…", false, []⟩,
  ⟨"376", "One-Way …", false, []⟩,
  ⟨"377", "Roads (T…", true, []⟩,
  ⟨"378", "Trunk Ro…", false, []⟩,
  ⟨"379", "Caulside…", false, []⟩,
  ⟨"38", "Farm and…", false, ["Art. 2 a…", "Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Art. 7 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"380", "Harbour …", false, []⟩,
  ⟨"381", "Social S…", false, ["Reg. 3 r…", "Reg. 4 a…"]⟩,
  ⟨"382", "One-Way …", true, ["- rev. 200…", "District…"]⟩,
  ⟨"383", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"384", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"385", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Export o…", true, ["- rev. 199…"]⟩,
  ⟨"387", "Royal Ul…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

