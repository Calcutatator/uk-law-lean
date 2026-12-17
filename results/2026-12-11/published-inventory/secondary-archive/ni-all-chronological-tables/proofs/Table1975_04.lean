import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"271", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"272", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Peripate…", false, []⟩,
  ⟨"274", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Miscella…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Fluorine…", true, ["- rev. 198…"]⟩,
  ⟨"277", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Building…", false, ["- rev. wit…"]⟩,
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
  ⟨"308", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["271", "273", "274", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "305", "306", "307", "308"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
