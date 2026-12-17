import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Road Rac…", true, []⟩,
  ⟨"244", "Road Rac…", true, []⟩,
  ⟨"245", "Road Rac…", true, []⟩,
  ⟨"246", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"247", "General …", true, ["- rev. 199…"]⟩,
  ⟨"248", "Statutor…", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"249", "Duke Str…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Social S…", false, []⟩,
  ⟨"250", "Foyle Ar…", false, []⟩,
  ⟨"251", "Park Par…", false, []⟩,
  ⟨"252", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"253", "Medicine…", false, []⟩,
  ⟨"254", "Medicine…", false, []⟩,
  ⟨"255", "Arthur S…", false, []⟩,
  ⟨"256", "Ivan Str…", false, []⟩,
  ⟨"257", "Industri…", false, []⟩,
  ⟨"258", "Companie…", false, ["- rev. wit…"]⟩,
  ⟨"259", "Industri…", false, []⟩,
  ⟨"26", "Social S…", false, []⟩,
  ⟨"260", "Industri…", false, []⟩,
  ⟨"261", "Route B9…", false, []⟩,
  ⟨"262", "Game Bir…", false, []⟩,
  ⟨"263", "Road Rac…", true, []⟩,
  ⟨"264", "Roads (T…", true, []⟩,
  ⟨"265", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"266", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Teachers…", false, ["Sch. 3 a…"]⟩,
  ⟨"268", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"269", "District…", false, ["Sch. am.…"]⟩,
  ⟨"27", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"270", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"271", "Educatio…", false, []⟩,
  ⟨"272", "Industri…", false, []⟩,
  ⟨"273", "Roads (T…", true, []⟩,
  ⟨"274", "Route C4…", false, []⟩,
  ⟨"275", "Route DR…", false, []⟩,
  ⟨"276", "Edith St…", false, []⟩,
  ⟨"277", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"278", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"279", "Money Pu…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

