import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Redundan…", false, []⟩,
  ⟨"244", "Magistra…", false, ["Rule 5 a…"]⟩,
  ⟨"245", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"246", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"247", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Road Rac…", true, []⟩,
  ⟨"249", "Environm…", false, []⟩,
  ⟨"25", "Temporar…", true, ["- rev. 199…"]⟩,
  ⟨"250", "Diseases…", false, []⟩,
  ⟨"251", "Fruit Ju…", true, ["- rev. 200…"]⟩,
  ⟨"252", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"253", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"254", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"255", "Schools …", false, []⟩,
  ⟨"256", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"257", "Road Tra…", false, ["Regs. 5,…"]⟩,
  ⟨"258", "Route B3…", false, []⟩,
  ⟨"259", "Road Rac…", true, []⟩,
  ⟨"26", "Companie…", false, ["Sch. am.…"]⟩,
  ⟨"260", "Road Rac…", true, []⟩,
  ⟨"261", "Londonde…", false, ["Art. 5 r…"]⟩,
  ⟨"262", "Farm and…", false, []⟩,
  ⟨"263", "Farm Div…", false, []⟩,
  ⟨"264", "Farm and…", false, ["Reg. 2 a…", "Reg. 7 s…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"265", "Farm Bus…", false, []⟩,
  ⟨"266", "Weighing…", true, ["- rev. 200…"]⟩,
  ⟨"267", "Companie…", false, []⟩,
  ⟨"268", "Companie…", true, ["- rev. SI …"]⟩,
  ⟨"269", "Companie…", true, ["- rev. SI …"]⟩,
  ⟨"27", "Companie…", false, []⟩,
  ⟨"270", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"271", "Control …", false, []⟩,
  ⟨"272", "Game Bir…", false, []⟩,
  ⟨"273", "Off-Stre…", false, ["- rev. 199…"]⟩,
  ⟨"274", "Route U6…", false, []⟩,
  ⟨"275", "Caulside…", false, []⟩,
  ⟨"276", "Medicine…", false, []⟩,
  ⟨"277", "General …", true, ["- rev. 199…"]⟩,
  ⟨"278", "Love Lan…", false, []⟩,
  ⟨"279", "Motor Ve…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

