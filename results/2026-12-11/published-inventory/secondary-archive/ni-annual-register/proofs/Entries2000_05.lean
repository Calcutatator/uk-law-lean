import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"280", "Beck Str…", false, []⟩,
  ⟨"281", "Longland…", false, []⟩,
  ⟨"282", "County C…", false, []⟩,
  ⟨"283", "Watersid…", false, []⟩,
  ⟨"284", "Medicine…", false, []⟩,
  ⟨"285", "Medicine…", false, []⟩,
  ⟨"286", "Medicine…", false, []⟩,
  ⟨"287", "Meat (Di…", true, ["- rev. 201…"]⟩,
  ⟨"288", "Roads (S…", false, ["Sch. 2 r…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"289", "Donegall…", false, []⟩,
  ⟨"29", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"290", "Route A2…", false, []⟩,
  ⟨"291", "Nicholso…", false, []⟩,
  ⟨"292", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"293", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"294", "Ship Str…", false, []⟩,
  ⟨"295", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"296", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"297", "Motor Ve…", false, []⟩,
  ⟨"298", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"299", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"3", "Social S…", false, []⟩,
  ⟨"30", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"300", "Magistra…", false, []⟩,
  ⟨"301", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"302", "Educatio…", false, []⟩,
  ⟨"303", "Food Irr…", true, ["- rev. 201…"]⟩,
  ⟨"304", "Medicine…", false, []⟩,
  ⟨"305", "Level Cr…", false, []⟩,
  ⟨"306", "Level Cr…", false, []⟩,
  ⟨"307", "Level Cr…", false, []⟩,
  ⟨"308", "Level Cr…", false, []⟩,
  ⟨"309", "Level Cr…", false, []⟩,
  ⟨"31", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Level Cr…", false, []⟩,
  ⟨"311", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"312", "Compulso…", false, []⟩,
  ⟨"313", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"314", "Police a…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

