import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"244", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"245", "Temporar…", true, []⟩,
  ⟨"246", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"247", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"248", "Road Rac…", true, []⟩,
  ⟨"249", "Road Rac…", true, []⟩,
  ⟨"25", "Route U1…", false, []⟩,
  ⟨"250", "Vegetabl…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Beet See…", true, ["- rev. 200…"]⟩,
  ⟨"252", "Fodder P…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Seeds (R…", false, ["- rev. wit…"]⟩,
  ⟨"254", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"256", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"257", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"258", "Curricul…", false, []⟩,
  ⟨"259", "Child Su…", false, []⟩,
  ⟨"26", "Insolven…", false, []⟩,
  ⟨"260", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"261", "Protecte…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Social S…", false, ["Mod. - 1…"]⟩,
  ⟨"263", "Social S…", false, ["Regs. 2,…"]⟩,
  ⟨"264", "Curricul…", false, ["Rev. in …"]⟩,
  ⟨"265", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"266", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"267", "Road Rac…", true, []⟩,
  ⟨"268", "Road Rac…", true, []⟩,
  ⟨"269", "Social S…", false, []⟩,
  ⟨"27", "Control …", false, []⟩,
  ⟨"270", "Flavouri…", true, ["- rev. 201…"]⟩,
  ⟨"271", "Statutor…", false, ["Reg. 3 a…", "Reg. 8 r…"]⟩,
  ⟨"272", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"273", "Industri…", false, []⟩,
  ⟨"274", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Northern…", false, []⟩,
  ⟨"276", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"277", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"278", "Judgemen…", true, ["- rev. 199…"]⟩,
  ⟨"279", "Magistra…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

