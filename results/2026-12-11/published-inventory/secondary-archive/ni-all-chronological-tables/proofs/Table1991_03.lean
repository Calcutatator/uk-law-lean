import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"279", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"28", "Companie…", false, []⟩,
  ⟨"280", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"281", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Temporar…", true, []⟩,
  ⟨"283", "Back Str…", false, []⟩,
  ⟨"284", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"285", "Price In…", false, []⟩,
  ⟨"286", "Hill Liv…", true, ["- rev. 199…"]⟩,
  ⟨"287", "Industri…", false, []⟩,
  ⟨"288", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Companie…", false, []⟩,
  ⟨"29", "Homes In…", false, ["- rev with…"]⟩
]
private def catalogueNumbers : List String := ["244", "245", "246", "247", "249", "250", "251", "252", "253", "254", "255", "256", "257", "26", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "277", "279", "28", "280", "281", "284", "285", "286", "287", "288", "289", "29"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
