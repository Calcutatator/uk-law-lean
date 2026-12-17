import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"280", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"281", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"283", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"284", "Temporar…", true, []⟩,
  ⟨"285", "Magistra…", false, []⟩,
  ⟨"286", "Rules of…", false, []⟩,
  ⟨"287", "Carnavy …", false, []⟩,
  ⟨"288", "Brownlow…", false, []⟩,
  ⟨"289", "Portadow…", false, []⟩,
  ⟨"29", "Level Cr…", false, []⟩,
  ⟨"290", "Camowen …", false, []⟩,
  ⟨"291", "Royal Ul…", false, []⟩,
  ⟨"292", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"293", "Gas Unde…", false, []⟩,
  ⟨"294", "Medicine…", false, []⟩,
  ⟨"295", "Educatio…", false, []⟩,
  ⟨"296", "Educatio…", false, []⟩,
  ⟨"297", "Temporar…", true, ["Art. 2 c…"]⟩,
  ⟨"298", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Road Rac…", true, []⟩,
  ⟨"3", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Level Cr…", false, []⟩,
  ⟨"300", "Occupati…", false, ["Sch. 2 r…"]⟩,
  ⟨"301", "Durnish …", false, []⟩,
  ⟨"302", "Winetave…", false, []⟩,
  ⟨"303", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"304", "Control …", false, ["Art. 1 a…", "Art. 2 s…", "Art. 6 s…"]⟩,
  ⟨"305", "Control …", false, []⟩,
  ⟨"306", "Domestic…", false, ["- rev. wit…"]⟩,
  ⟨"307", "Temporar…", true, []⟩,
  ⟨"308", "Industri…", false, ["Art. 7 a…", "Art. 8 a…", "Art. 8A …"]⟩,
  ⟨"309", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"31", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"310", "Road Rac…", true, []⟩,
  ⟨"311", "Route B2…", false, []⟩,
  ⟨"312", "Industri…", false, []⟩,
  ⟨"313", "McKnight…", false, []⟩,
  ⟨"314", "Angling …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

