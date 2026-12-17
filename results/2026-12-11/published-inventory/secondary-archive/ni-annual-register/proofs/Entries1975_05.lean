import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "National…", true, ["- rev. 197…"]⟩,
  ⟨"280", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"281", "Cereal B…", true, ["- rev. 198…"]⟩,
  ⟨"282", "Coroners…", false, []⟩,
  ⟨"283", "Colourin…", false, []⟩,
  ⟨"284", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"285", "Building…", false, []⟩,
  ⟨"286", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"287", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"288", "Health a…", false, []⟩,
  ⟨"289", "No Detai…", true, []⟩,
  ⟨"29", "Friendly…", false, []⟩,
  ⟨"290", "Toys (Sa…", false, ["- rev. wit…"]⟩,
  ⟨"291", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"292", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"293", "Children…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Sales, M…", false, ["Am. - 19…", "Pt. III …", "Pt. 111 …", "Art. 3 a…", "Art. 3 r…", "Art. 5 a…", "Art. 8 a…", "Art. 9 s…", "Art. 13 …", "Art. 13A…", "Art. 15 …", "Arts. 16…", "Art. 23 …"]⟩,
  ⟨"295", "Family A…", false, []⟩,
  ⟨"296", "Public S…", true, ["- rev. 197…"]⟩,
  ⟨"297", "Invalid …", true, ["- rev. 199…"]⟩,
  ⟨"298", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Cattle W…", false, []⟩,
  ⟨"300", "Local", true, []⟩,
  ⟨"301", "House-Bu…", false, []⟩,
  ⟨"302", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"303", "Employme…", false, []⟩,
  ⟨"304", "Local", true, []⟩,
  ⟨"305", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"306", "Housing …", false, []⟩,
  ⟨"307", "Housing …", false, []⟩,
  ⟨"308", "Social S…", false, []⟩,
  ⟨"309", "Child Be…", true, ["- spent"]⟩,
  ⟨"31", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Heating …", true, ["- rev. SI …"]⟩,
  ⟨"311", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"312", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"313", "Glazed C…", true, ["- rev. SI …"]⟩,
  ⟨"314", "Students…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

