import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"274", "Developm…", true, ["- spent"]⟩,
  ⟨"275", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"276", "Foyle Ar…", false, []⟩,
  ⟨"277", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"278", "Weights …", false, []⟩,
  ⟨"279", "Health S…", true, ["- spent"]⟩,
  ⟨"28", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"280", "NI Winte…", true, ["- expired"]⟩,
  ⟨"281", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"282", "Solvents…", true, ["- rev. 199…"]⟩,
  ⟨"283", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"284", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"285", "Orchard …", true, ["- spent"]⟩,
  ⟨"286", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"287", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"288", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"289", "Electric…", true, ["- spent"]⟩,
  ⟨"29", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"290", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"291", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"292", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"293", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"294", "Rabbits …", false, ["Excl.- 2…", "Am. - SI…", "Art. 5 r…"]⟩,
  ⟨"295", "Diseases…", false, []⟩,
  ⟨"296", "Diseases…", true, ["- rev. 197…"]⟩,
  ⟨"297", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"298", "Local", true, []⟩,
  ⟨"299", "Housing …", true, ["- spent"]⟩,
  ⟨"3", "NI 7 per…", false, []⟩,
  ⟨"30", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"300", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"301", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"302", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"303", "Local", true, []⟩,
  ⟨"304", "Local", true, []⟩,
  ⟨"305", "Ulster S…", true, ["- spent"]⟩,
  ⟨"306", "Escallop…", true, ["- rev. 197…"]⟩,
  ⟨"307", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"308", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"309", "Housing …", true, ["- spent"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"310", "Livestoc…", true, ["- rev. 196…"]⟩,
  ⟨"311", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"312", "Radioact…", true, ["- rev. 198…"]⟩,
  ⟨"313", "Radioact…", false, ["- rev. 201…", "Arts. 2,…", "Sch. E a…"]⟩,
  ⟨"314", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…"]⟩,
  ⟨"315", "Foot-and…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["274", "275", "276", "277", "278", "279", "28", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "294", "295", "296", "297", "299", "3", "30", "300", "302", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
