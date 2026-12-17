import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"314", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

