import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"263", "Social S…", false, []⟩,
  ⟨"264", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"265", "Pensions…", false, []⟩,
  ⟨"266", "Route A1…", false, []⟩,
  ⟨"267", "Occupati…", true, ["rev. w/e…"]⟩,
  ⟨"268", "Industri…", false, []⟩,
  ⟨"269", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"27", "Cattle I…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…"]⟩,
  ⟨"270", "Passenge…", false, []⟩,
  ⟨"271", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"272", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Students…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Employme…", false, []⟩,
  ⟨"275", "Road Rac…", true, []⟩,
  ⟨"276", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"277", "Railway …", false, []⟩,
  ⟨"278", "Superann…", true, ["- rev. 200…"]⟩,
  ⟨"279", "Cattle I…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7A …", "Reg. 8 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"28", "Industri…", true, ["- rev. 201…"]⟩,
  ⟨"280", "Code of …", false, []⟩,
  ⟨"281", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"282", "Roads (S…", false, []⟩,
  ⟨"283", "Route U7…", false, []⟩,
  ⟨"284", "Athoe St…", false, []⟩,
  ⟨"285", "Route UR…", false, []⟩,
  ⟨"286", "Local Go…", false, []⟩,
  ⟨"287", "Code of …", false, []⟩,
  ⟨"288", "Waste an…", false, []⟩,
  ⟨"289", "Special …", false, ["- rev. wit…"]⟩,
  ⟨"29", "Industri…", false, ["Reg. 5 a…", "Reg. 6 a…", "Reg. 7A …"]⟩,
  ⟨"290", "Game Bir…", false, []⟩,
  ⟨"291", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"292", "One-Way …", false, []⟩,
  ⟨"293", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Health S…", false, []⟩,
  ⟨"295", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"296", "Road Tra…", false, []⟩,
  ⟨"297", "Disabled…", false, []⟩,
  ⟨"298", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Health a…", false, []⟩,
  ⟨"3", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"30", "Industri…", false, []⟩,
  ⟨"300", "Students…", false, ["- rev. wit…"]⟩,
  ⟨"301", "Health S…", false, ["Art. 3 a…", "Art. 3 r…"]⟩,
  ⟨"302", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Educatio…", false, []⟩,
  ⟨"304", "Green Pa…", false, []⟩,
  ⟨"305", "Belfast …", false, []⟩,
  ⟨"306", "Educatio…", false, []⟩,
  ⟨"307", "Educatio…", false, []⟩,
  ⟨"308", "Arable A…", false, ["- rev. wit…"]⟩,
  ⟨"309", "New Deal…", false, []⟩
]
private def catalogueNumbers : List String := ["263", "264", "265", "267", "268", "269", "27", "270", "272", "273", "274", "276", "278", "279", "28", "280", "281", "286", "287", "288", "289", "29", "290", "293", "294", "296", "297", "298", "299", "3", "30", "300", "301", "303", "304", "305", "306", "307", "308", "309"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
