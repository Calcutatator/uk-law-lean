import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Magistra…", false, []⟩,
  ⟨"244", "Industri…", false, []⟩,
  ⟨"245", "Sludge (…", false, []⟩,
  ⟨"246", "Companie…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"247", "Somerset…", false, []⟩,
  ⟨"248", "Census R…", true, ["- rev. 200…"]⟩,
  ⟨"249", "Educatio…", false, []⟩,
  ⟨"25", "Criminal…", false, []⟩,
  ⟨"250", "Upgraded…", true, ["- rev. 201…"]⟩,
  ⟨"251", "Roads (T…", true, []⟩,
  ⟨"252", "Roads (T…", true, []⟩,
  ⟨"253", "Roads (T…", true, []⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "Legal Ai…", false, []⟩,
  ⟨"256", "Industri…", false, []⟩,
  ⟨"257", "Industri…", false, []⟩,
  ⟨"258", "Northern…", true, ["- rev. 200…"]⟩,
  ⟨"259", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"26", "Carnbroc…", false, []⟩,
  ⟨"260", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"261", "Social S…", false, []⟩,
  ⟨"262", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Roads (T…", true, []⟩,
  ⟨"264", "Temporar…", true, []⟩,
  ⟨"265", "Wilson S…", false, []⟩,
  ⟨"266", "Former R…", false, []⟩,
  ⟨"267", "Rules of…", false, []⟩,
  ⟨"268", "Agricult…", false, []⟩,
  ⟨"269", "County C…", false, []⟩,
  ⟨"27", "Belvoir …", false, []⟩,
  ⟨"270", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"271", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Industri…", false, []⟩,
  ⟨"274", "Industri…", false, []⟩,
  ⟨"275", "Knights'…", false, []⟩,
  ⟨"276", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"277", "Employme…", false, []⟩,
  ⟨"278", "County C…", false, []⟩,
  ⟨"279", "County C…", false, ["Rules 1 …", "Rule 4 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

