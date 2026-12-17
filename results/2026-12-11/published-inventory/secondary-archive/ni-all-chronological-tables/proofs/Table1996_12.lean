import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"607", "Moorland…", false, []⟩,
  ⟨"608", "Habitat …", false, []⟩,
  ⟨"609", "Countrys…", false, ["Reg. 2 r…"]⟩,
  ⟨"61", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"610", "Organic …", false, []⟩,
  ⟨"611", "Beef Spe…", false, ["- rev. wit…"]⟩,
  ⟨"612", "Lagansid…", false, []⟩,
  ⟨"613", "Road Hum…", true, ["- rev. 199…"]⟩,
  ⟨"614", "Traffic …", false, []⟩,
  ⟨"615", "Temporar…", false, []⟩,
  ⟨"616", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"617", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"618", "Contract…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 s…", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 13B…", "Sch. 1 a…", "Sch. 1 P…", "Sch. 2 a…"]⟩,
  ⟨"619", "Occupati…", false, ["Pt. 8 re…", "Regs. mo…", "Regs. ap…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 1A …", "Reg. 2 a…", "Reg. 2A …", "Regs. 3 …", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 7B …", "Reg. 7C …", "Reg. 7D …", "Reg. 7ZC…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 8 s…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Regs. 18…", "Reg. 20 …", "Sch. 1 a…", "Sch. 1A …", "Schs. 2,…"]⟩,
  ⟨"62", "Guarante…", false, []⟩,
  ⟨"620", "Personal…", false, ["Reg. 2 r…"]⟩,
  ⟨"621", "Occupati…", false, ["Contd. -…", "Reg. 1 a…", "Reg. 1 s…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 4A …", "Reg. 4B …", "Reg. 4C …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Regs. 12…", "Reg. 13 …"]⟩,
  ⟨"622", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Sch. 10 …"]⟩,
  ⟨"623", "Control …", false, []⟩,
  ⟨"624", "Medicine…", false, []⟩,
  ⟨"625", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"626", "Medicine…", false, []⟩,
  ⟨"63", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"64", "Road Rac…", true, []⟩,
  ⟨"65", "Child Su…", false, ["Regs, 2,…"]⟩,
  ⟨"66", "Springto…", false, []⟩,
  ⟨"67", "Temporar…", true, []⟩,
  ⟨"68", "Temporar…", true, []⟩,
  ⟨"69", "Traffic …", false, []⟩,
  ⟨"7", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"70", "Crown Co…", false, ["Rule 2 a…"]⟩,
  ⟨"71", "Crown Co…", false, ["Rule 1 a…"]⟩,
  ⟨"72", "Social S…", false, ["Reg. 5 r…"]⟩,
  ⟨"73", "Social S…", false, ["Arts. 3 …", "Art. 16 …", "Art. 17 …", "Art. 18 …", "Arts. 19…", "Schs. 1 …"]⟩,
  ⟨"74", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"75", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"76", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"78", "Income S…", false, []⟩,
  ⟨"79", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"8", "Thornwoo…", false, []⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Diseases…", false, ["Restrict…", "Sch. am.…"]⟩,
  ⟨"82", "Diseases…", false, []⟩,
  ⟨"83", "Health a…", false, []⟩,
  ⟨"84", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"85", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"86", "Judicial…", false, []⟩,
  ⟨"87", "Departme…", false, []⟩
]
private def catalogueNumbers : List String := ["607", "608", "609", "61", "610", "611", "612", "613", "614", "615", "616", "617", "618", "619", "62", "620", "621", "622", "623", "63", "65", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "81", "82", "83", "84", "85", "86", "87"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
