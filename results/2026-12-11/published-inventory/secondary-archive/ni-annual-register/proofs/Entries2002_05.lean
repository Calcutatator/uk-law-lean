import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Sulphur …", false, ["- rev. wit…"]⟩,
  ⟨"280", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"281", "Bus Lane…", false, []⟩,
  ⟨"282", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"283", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"284", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"285", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"286", "Part-tim…", false, []⟩,
  ⟨"287", "On-Stree…", false, []⟩,
  ⟨"288", "Prohibit…", false, []⟩,
  ⟨"289", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Marketin…", false, ["- rev. wit…"]⟩,
  ⟨"290", "Parking …", false, []⟩,
  ⟨"291", "Gas Orde…", false, []⟩,
  ⟨"292", "Regulati…", false, []⟩,
  ⟨"293", "Food (Pe…", true, ["- rev. 200…"]⟩,
  ⟨"294", "Motor Ve…", false, []⟩,
  ⟨"295", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"296", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"297", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"298", "Fixed-te…", false, ["Reg. 7 a…", "Reg. 7A …", "Reg. 15 …", "Reg. 18 …"]⟩,
  ⟨"299", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"3", "Parking …", false, []⟩,
  ⟨"30", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"300", "Batterie…", false, []⟩,
  ⟨"301", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"302", "Biocidal…", true, ["- rev. 201…"]⟩,
  ⟨"303", "Control …", false, []⟩,
  ⟨"304", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"305", "One-Way …", false, []⟩,
  ⟨"306", "Malone P…", false, []⟩,
  ⟨"307", "Food (Fi…", true, ["- rev. 200…"]⟩,
  ⟨"308", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"309", "Measurin…", false, ["- rev. wit…"]⟩,
  ⟨"31", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Route U1…", false, []⟩,
  ⟨"311", "Health a…", false, []⟩,
  ⟨"312", "Issac's …", false, []⟩,
  ⟨"313", "Old Road…", false, []⟩,
  ⟨"314", "Hibernia…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

