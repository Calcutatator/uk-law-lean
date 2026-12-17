import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"190", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"191", "Road Rac…", true, []⟩,
  ⟨"192", "Cinemato…", false, []⟩,
  ⟨"193", "Route C1…", false, []⟩,
  ⟨"194", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"195", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"196", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"198", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Rules of…", false, []⟩,
  ⟨"20", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"200", "Control …", false, ["Sch. rev…"]⟩,
  ⟨"201", "Dairy Pr…", true, ["- rev. 199…"]⟩,
  ⟨"202", "Departme…", false, []⟩,
  ⟨"203", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Educatio…", false, []⟩,
  ⟨"205", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"207", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"208", "Births, …", true, ["- rev. 199…"]⟩,
  ⟨"209", "Construc…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"210", "Judicial…", false, []⟩,
  ⟨"211", "Welfare …", false, []⟩,
  ⟨"212", "One-Way …", false, []⟩,
  ⟨"213", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"214", "Lenamore…", false, []⟩,
  ⟨"215", "Rathfril…", false, []⟩,
  ⟨"216", "Sex Disc…", false, []⟩,
  ⟨"217", "Judgment…", true, ["- rev. 199…"]⟩,
  ⟨"218", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"22", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"220", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"221", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"222", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"223", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"224", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"225", "Insolven…", false, ["Appl. wi…", "Am. - 20…", "Pt. 3 su…", "Art. 3 a…", "Art. 4 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 10 …", "Art. 16 …", "Art. 18 …", "Art. 19 …", "Sch. 1 s…", "Sch. 1 m…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 s…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 3 a…", "Sch. 3 P…", "Sch. 4 m…", "Sch. 4 a…", "Sch. 5 m…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 m…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 7 m…", "Sch. 8 m…", "Sch. 8 s…", "Sch. 9 a…", "Sch. 9 F…", "Sch. 9, …", "Sch. 10 …"]⟩,
  ⟨"226", "Units of…", false, []⟩,
  ⟨"227", "Weights …", false, []⟩,
  ⟨"228", "Weights …", false, []⟩,
  ⟨"229", "Weights …", false, ["Sch. am.…"]⟩,
  ⟨"23", "Route U7…", false, []⟩,
  ⟨"230", "Weights …", false, []⟩
]
private def catalogueNumbers : List String := ["190", "192", "194", "195", "196", "197", "198", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "230"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
