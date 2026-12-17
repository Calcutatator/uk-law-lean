import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Traffic …", false, []⟩,
  ⟨"244", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"245", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"246", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"247", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Roads (T…", true, []⟩,
  ⟨"249", "Family C…", false, ["Reg. 6 r…", "Reg. 9 r…", "Reg. 10 …"]⟩,
  ⟨"25", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"250", "Adopted …", true, ["- rev. 199…"]⟩,
  ⟨"251", "Petroleu…", true, ["- rev. 199…"]⟩,
  ⟨"252", "Adoption…", false, []⟩,
  ⟨"253", "Adoption…", false, ["Reg.1 am…", "Regs. 2,…", "Reg. 5 a…", "Reg. 5A …", "Reg. 7 m…", "Reg. 8 a…", "Regs. 8 …", "Regs. 12…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Sch. am.…"]⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"256", "Roads (S…", false, ["Art. 3 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"257", "Roads (S…", false, ["Art. 2 r…", "Art. 3 r…"]⟩,
  ⟨"258", "Roads (T…", true, []⟩,
  ⟨"259", "Roads (T…", true, []⟩,
  ⟨"26", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"260", "Housing …", false, ["Regs. 3,…"]⟩,
  ⟨"261", "Tetrachl…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Road Rac…", true, []⟩,
  ⟨"263", "River Co…", false, []⟩,
  ⟨"264", "Carnraws…", false, []⟩,
  ⟨"265", "Former R…", false, []⟩,
  ⟨"266", "Ballyora…", false, []⟩,
  ⟨"267", "Road Rac…", true, []⟩,
  ⟨"268", "Sight Te…", true, ["- rev. 198…"]⟩,
  ⟨"269", "General …", true, ["- rev. 200…"]⟩,
  ⟨"27", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"270", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"271", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"273", "Medicine…", false, []⟩,
  ⟨"274", "Medicine…", false, []⟩,
  ⟨"275", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"276", "Former R…", false, []⟩,
  ⟨"277", "Boyd Str…", false, []⟩,
  ⟨"278", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"279", "County C…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

