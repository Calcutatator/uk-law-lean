import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Legal Ai…", false, []⟩,
  ⟨"244", "Road Rac…", true, []⟩,
  ⟨"245", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"246", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"247", "Firearms…", false, []⟩,
  ⟨"248", "Children…", false, []⟩,
  ⟨"249", "Route A3…", false, []⟩,
  ⟨"25", "Milk Mar…", false, ["Reg. 20 …", "Reg. 26 …", "Reg. 26A…"]⟩,
  ⟨"250", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Curricul…", false, []⟩,
  ⟨"252", "Game Bir…", false, []⟩,
  ⟨"253", "Temporar…", true, []⟩,
  ⟨"254", "Temporar…", true, []⟩,
  ⟨"255", "Judicial…", false, ["Reg. 4 a…", "Reg. 8 r…", "Reg. 20 …", "Reg. 28A…", "Reg. 29 …", "Regs. 33…", "Reg. 36A…", "Reg. 37 …"]⟩,
  ⟨"256", "Animals …", false, ["Reg. 73A…", "Sch. 2 a…"]⟩,
  ⟨"257", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"258", "Price In…", false, []⟩,
  ⟨"259", "Road Rac…", true, []⟩,
  ⟨"26", "Provisio…", true, ["- rev. 201…"]⟩,
  ⟨"260", "Road Rac…", true, []⟩,
  ⟨"261", "Extingui…", false, []⟩,
  ⟨"262", "Duncrue …", false, []⟩,
  ⟨"263", "Extracti…", true, ["- rev. 201…"]⟩,
  ⟨"264", "Prison a…", false, []⟩,
  ⟨"265", "Road Rac…", true, []⟩,
  ⟨"266", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Fir Road…", false, []⟩,
  ⟨"268", "Experime…", false, []⟩,
  ⟨"269", "Water (T…", false, []⟩,
  ⟨"27", "Marketin…", false, []⟩,
  ⟨"270", "Road Rac…", true, []⟩,
  ⟨"271", "Road Rac…", true, []⟩,
  ⟨"272", "Road Rac…", true, []⟩,
  ⟨"273", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"274", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"275", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"276", "Route DR…", false, []⟩,
  ⟨"277", "Grammar …", true, ["- rev. 200…"]⟩,
  ⟨"278", "Road Rac…", true, []⟩,
  ⟨"279", "Educatio…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

