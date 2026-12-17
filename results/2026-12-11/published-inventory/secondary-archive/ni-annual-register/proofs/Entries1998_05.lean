import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"309", "New Deal…", false, []⟩,
  ⟨"31", "Prescrip…", false, []⟩,
  ⟨"310", "Fish Hea…", true, ["- rev. 200…"]⟩,
  ⟨"311", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"312", "Social S…", false, []⟩,
  ⟨"313", "Medicine…", false, []⟩,
  ⟨"314", "Prescrip…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

