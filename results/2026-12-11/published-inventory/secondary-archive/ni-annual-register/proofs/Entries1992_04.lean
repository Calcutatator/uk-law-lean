import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"244", "Temporar…", true, []⟩,
  ⟨"245", "Temporar…", true, []⟩,
  ⟨"246", "Temporay…", true, []⟩,
  ⟨"247", "Route A5…", false, []⟩,
  ⟨"248", "County C…", false, []⟩,
  ⟨"249", "County C…", false, []⟩,
  ⟨"25", "Route DR…", false, []⟩,
  ⟨"250", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"251", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"252", "Children…", false, []⟩,
  ⟨"253", "Pollutio…", false, []⟩,
  ⟨"254", "Waste Co…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Health a…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"256", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"257", "Companie…", false, []⟩,
  ⟨"258", "Companie…", false, []⟩,
  ⟨"259", "Road Rac…", true, []⟩,
  ⟨"26", "Leaside …", false, []⟩,
  ⟨"260", "Road Tra…", true, ["- rev.1997…"]⟩,
  ⟨"261", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"264", "Planning…", false, []⟩,
  ⟨"265", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"266", "Agricult…", false, []⟩,
  ⟨"267", "Route B6…", false, []⟩,
  ⟨"268", "Havelock…", false, []⟩,
  ⟨"269", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Statutor…", false, ["Art. 2 r…"]⟩,
  ⟨"270", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"271", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"272", "Price In…", false, []⟩,
  ⟨"273", "Horses P…", false, []⟩,
  ⟨"274", "Horses (…", false, []⟩,
  ⟨"275", "Motor Ve…", false, []⟩,
  ⟨"276", "Road Rac…", true, []⟩,
  ⟨"277", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"278", "Child Su…", false, []⟩,
  ⟨"279", "Educatio…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

