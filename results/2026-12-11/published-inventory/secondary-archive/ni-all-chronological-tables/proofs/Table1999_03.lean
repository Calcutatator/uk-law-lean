import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"242", "Social S…", false, []⟩,
  ⟨"243", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"244", "Misc. Fo…", false, ["Reg. 14 …"]⟩,
  ⟨"245", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"246", "Social S…", false, ["Art. 8 r…", "Art. 9 r…", "Art. 10 …", "Art. 11 …", "Art. 13 …"]⟩,
  ⟨"247", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"248", "Route C2…", false, []⟩,
  ⟨"249", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"25", "Criminal…", false, []⟩,
  ⟨"250", "Electric…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"252", "Misuse o…", false, []⟩,
  ⟨"253", "Back Str…", false, []⟩,
  ⟨"254", "Pharmace…", false, []⟩,
  ⟨"255", "Food (An…", true, ["- rev. 199…"]⟩,
  ⟨"256", "Civil Ev…", false, []⟩,
  ⟨"257", "Road Rac…", true, []⟩,
  ⟨"258", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 a…", "Sch. 1 a…", "Sch. 2 T…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"259", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"26", "Industri…", false, []⟩,
  ⟨"260", "Legal Ai…", false, []⟩,
  ⟨"261", "Animal F…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Court Fu…", false, []⟩,
  ⟨"263", "Tubercul…", false, ["Art. 2 a…", "Art. 4A …", "Art. 5 a…", "Art. 6A …", "Art. 10 …", "Art. 11 …", "Art. 11A…", "Art. 17 …"]⟩,
  ⟨"264", "Tubercul…", false, ["Sch. am.…"]⟩,
  ⟨"265", "Cattle I…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …"]⟩,
  ⟨"266", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"267", "Social S…", false, []⟩,
  ⟨"268", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"269", "Curricul…", false, []⟩,
  ⟨"27", "Street W…", false, []⟩,
  ⟨"270", "Curricul…", false, []⟩,
  ⟨"271", "Social S…", false, []⟩,
  ⟨"272", "Social S…", false, []⟩,
  ⟨"273", "One-Way …", false, []⟩,
  ⟨"274", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"276", "General …", true, ["- rev. 200…"]⟩,
  ⟨"277", "Unfair D…", false, []⟩,
  ⟨"278", "New Deal…", false, ["Sch. am.…"]⟩,
  ⟨"279", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"28", "Juvenile…", true, ["- rev. 200…"]⟩,
  ⟨"280", "Kingsway…", false, []⟩,
  ⟨"281", "Road Rac…", true, []⟩,
  ⟨"282", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"283", "Road Rac…", true, []⟩,
  ⟨"284", "Food Saf…", false, []⟩,
  ⟨"285", "Food Saf…", true, ["- rev. 201…"]⟩,
  ⟨"286", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"287", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"288", "Smoke Co…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["242", "244", "245", "246", "249", "25", "250", "251", "252", "254", "255", "256", "258", "259", "26", "260", "261", "262", "263", "264", "265", "267", "269", "27", "270", "271", "272", "274", "275", "276", "277", "278", "279", "28", "282", "284", "285", "286", "287", "288"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
