import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Route A3…", false, []⟩,
  ⟨"244", "Road Rac…", true, []⟩,
  ⟨"245", "Temporar…", true, []⟩,
  ⟨"246", "Disclosu…", false, []⟩,
  ⟨"247", "Equipmen…", true, ["- rev. 201…"]⟩,
  ⟨"248", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"249", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Register…", false, []⟩,
  ⟨"250", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Offshore…", false, []⟩,
  ⟨"252", "Financia…", false, ["Regs. ap…", "Regs. 6,…"]⟩,
  ⟨"253", "Royal Ul…", false, []⟩,
  ⟨"254", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Road Rac…", true, []⟩,
  ⟨"256", "Route UR…", false, []⟩,
  ⟨"257", "Route B1…", false, []⟩,
  ⟨"258", "Arable A…", false, []⟩,
  ⟨"259", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"26", "Jobseeke…", false, ["Art. 2 a…"]⟩,
  ⟨"260", "Teachers…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 20 …", "Sch. rev…", "Sch. am.…"]⟩,
  ⟨"261", "Police a…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Marking …", false, ["Regs. Co…", "Reg. 2 a…"]⟩,
  ⟨"263", "Road Rac…", true, []⟩,
  ⟨"264", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Registra…", true, ["- rev. 200…"]⟩,
  ⟨"266", "Route C2…", false, []⟩,
  ⟨"267", "Juries (…", false, []⟩,
  ⟨"268", "Form of …", false, []⟩,
  ⟨"269", "Juries R…", false, ["Reg. 4 a…", "Sch. 1 a…", "Sch. 1A …"]⟩,
  ⟨"27", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"270", "Road Rac…", true, []⟩,
  ⟨"271", "Road Rac…", true, []⟩,
  ⟨"272", "Northern…", false, []⟩,
  ⟨"273", "Diseases…", false, []⟩,
  ⟨"274", "Equine V…", false, []⟩,
  ⟨"275", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"276", "Industri…", false, []⟩,
  ⟨"277", "Road Rac…", true, []⟩,
  ⟨"278", "Route A4…", false, []⟩,
  ⟨"279", "Route B1…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

