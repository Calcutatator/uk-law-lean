import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Emission…", false, ["Reg. 2 a…"]⟩,
  ⟨"280", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"281", "One-Way …", false, []⟩,
  ⟨"282", "Prohibit…", false, []⟩,
  ⟨"283", "Prohibit…", false, []⟩,
  ⟨"284", "Parking …", false, ["Art. 1 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"285", "Parking …", false, ["Art. 2 r…"]⟩,
  ⟨"286", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"287", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"288", "Parking …", false, []⟩,
  ⟨"289", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"29", "Misuse o…", false, []⟩,
  ⟨"290", "Road Rac…", true, []⟩,
  ⟨"291", "Donaghad…", false, []⟩,
  ⟨"292", "Parking …", false, []⟩,
  ⟨"293", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"294", "Licensin…", false, []⟩,
  ⟨"295", "Licensin…", false, []⟩,
  ⟨"296", "Licensin…", false, []⟩,
  ⟨"297", "Crown Co…", false, []⟩,
  ⟨"298", "Crown Co…", false, []⟩,
  ⟨"299", "Rules of…", false, []⟩,
  ⟨"3", "Parking …", false, []⟩,
  ⟨"30", "Disabled…", false, []⟩,
  ⟨"300", "County C…", false, []⟩,
  ⟨"301", "Family P…", false, []⟩,
  ⟨"302", "County C…", false, []⟩,
  ⟨"303", "Magistra…", false, []⟩,
  ⟨"304", "Magistra…", false, []⟩,
  ⟨"305", "Cycle Ro…", false, []⟩,
  ⟨"306", "Parking …", false, ["Art. 5 a…", "Art. 11 …", "Sch. 2 a…"]⟩,
  ⟨"307", "Taxi Bus…", false, ["Sch. am.…"]⟩,
  ⟨"308", "Control …", false, []⟩,
  ⟨"309", "Pollutio…", false, []⟩,
  ⟨"31", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"310", "Housing …", false, []⟩,
  ⟨"311", "Road Rac…", true, []⟩,
  ⟨"312", "Financia…", false, []⟩,
  ⟨"313", "Food Hyg…", false, []⟩,
  ⟨"314", "Food Hyg…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

