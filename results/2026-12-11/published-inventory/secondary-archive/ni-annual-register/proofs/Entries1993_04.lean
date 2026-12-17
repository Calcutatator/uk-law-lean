import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Kernan G…", false, []⟩,
  ⟨"244", "Laganban…", false, []⟩,
  ⟨"245", "Route A1…", false, []⟩,
  ⟨"246", "Motor Ve…", false, []⟩,
  ⟨"247", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Coolmore…", false, []⟩,
  ⟨"249", "Royal Ul…", false, ["Am. - 20…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 10A…", "Reg. 10B…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 19 …", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"25", "Asbestos…", false, ["- rev. wit…"]⟩,
  ⟨"250", "Soft Dri…", true, ["- rev. 199…"]⟩,
  ⟨"251", "Poultry …", false, []⟩,
  ⟨"252", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"253", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"254", "Unfair D…", true, ["- rev. 199…"]⟩,
  ⟨"255", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"256", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"257", "Educatio…", false, []⟩,
  ⟨"258", "Seed Pot…", false, []⟩,
  ⟨"259", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"26", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"260", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"261", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Artifici…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"263", "Extingui…", false, []⟩,
  ⟨"264", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Route A5…", false, []⟩,
  ⟨"266", "Legal Ai…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Companie…", false, ["- rev. wit…"]⟩,
  ⟨"268", "Packagin…", true, ["- rev. 200…"]⟩,
  ⟨"269", "Temporar…", true, []⟩,
  ⟨"27", "Health a…", false, []⟩,
  ⟨"270", "Destruct…", true, ["- rev. SI2…"]⟩,
  ⟨"271", "Road Rac…", true, []⟩,
  ⟨"272", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Curricul…", false, ["Rev. in …", "Art. 8 a…"]⟩,
  ⟨"274", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"275", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"276", "Planning…", false, []⟩,
  ⟨"277", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"278", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"279", "Game Bir…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

