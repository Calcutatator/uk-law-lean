import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Agricult…", false, []⟩,
  ⟨"244", "River Co…", false, []⟩,
  ⟨"245", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"246", "General …", true, ["- rev. 199…"]⟩,
  ⟨"247", "Medicine…", false, []⟩,
  ⟨"248", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"249", "Commissi…", false, ["- rev. wit…"]⟩,
  ⟨"25", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"250", "Disabled…", false, []⟩,
  ⟨"251", "Road Rac…", true, []⟩,
  ⟨"252", "Roads (T…", true, []⟩,
  ⟨"253", "Agricult…", false, []⟩,
  ⟨"254", "Social S…", false, []⟩,
  ⟨"255", "Legal Ai…", false, []⟩,
  ⟨"256", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"257", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"258", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"26", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"260", "Road Rac…", true, []⟩,
  ⟨"261", "Road Rac…", true, []⟩,
  ⟨"262", "Ulster S…", false, ["Reg. 5 a…"]⟩,
  ⟨"263", "Ionising…", true, ["- rev. 200…"]⟩,
  ⟨"264", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"265", "Agricult…", false, []⟩,
  ⟨"266", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Industri…", false, []⟩,
  ⟨"268", "Industri…", false, []⟩,
  ⟨"269", "Road Rac…", true, []⟩,
  ⟨"27", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"270", "Road Rac…", true, []⟩,
  ⟨"271", "Health a…", false, []⟩,
  ⟨"272", "Road Rac…", true, []⟩,
  ⟨"273", "Child Be…", false, []⟩,
  ⟨"274", "Income S…", false, ["Reg. 2 r…", "Regs. 4,…", "Sch. rev…"]⟩,
  ⟨"275", "Income S…", false, []⟩,
  ⟨"276", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"277", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"278", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"279", "Set-Asid…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Regs. 8,…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Regs. 13…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 s…", "Schs. 4,…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

