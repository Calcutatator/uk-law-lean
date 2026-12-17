import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"29", "Homes In…", false, ["- rev with…"]⟩,
  ⟨"290", "Companie…", false, []⟩,
  ⟨"291", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"292", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"293", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"294", "Insolven…", false, []⟩,
  ⟨"295", "Banks (A…", false, ["Art. 2 a…", "Art. 3 r…", "Sch. rev…", "Sch. am.…"]⟩,
  ⟨"296", "Departme…", false, []⟩,
  ⟨"297", "Penalty …", false, []⟩,
  ⟨"298", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Montgome…", false, []⟩,
  ⟨"3", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Vehicle …", false, []⟩,
  ⟨"300", "Insolven…", false, []⟩,
  ⟨"301", "Insolven…", false, ["Appl. wi…", "Sch. am.…"]⟩,
  ⟨"302", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"304", "Blue Ear…", false, []⟩,
  ⟨"305", "Zoonoses…", false, ["Art. 4 a…", "Art. 10 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"306", "Control …", false, []⟩,
  ⟨"307", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"308", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"309", "Child Be…", false, []⟩,
  ⟨"31", "Swilly G…", false, []⟩,
  ⟨"310", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"311", "Route A2…", false, []⟩,
  ⟨"312", "Firemens…", true, ["- rev. 200…"]⟩,
  ⟨"313", "Industri…", false, []⟩,
  ⟨"314", "Social S…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

