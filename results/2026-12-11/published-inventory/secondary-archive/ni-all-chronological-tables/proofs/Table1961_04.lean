import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"39", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"4", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"40", "National…", true, ["- rev. 196…"]⟩,
  ⟨"41", "National…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"44", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"45", "National…", true, ["- rev. 197…"]⟩,
  ⟨"46", "Poultry …", false, ["Am. - 19…"]⟩,
  ⟨"47", "National…", false, ["Am. - 19…"]⟩,
  ⟨"48", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Non-Cont…", true, ["- spent"]⟩,
  ⟨"51", "Housing …", true, ["- expired"]⟩,
  ⟨"52", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"53", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Betting …", true, ["- spent"]⟩,
  ⟨"55", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"57", "National…", false, ["Appl. wi…"]⟩,
  ⟨"58", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"59", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"6", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"60", "National…", false, []⟩,
  ⟨"61", "Crematio…", false, ["Sch. For…"]⟩,
  ⟨"62", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"63", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"64", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Training…", true, ["- expired"]⟩,
  ⟨"66", "National…", true, ["- rev. 196…"]⟩,
  ⟨"67", "National…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"69", "National…", true, ["- spent"]⟩,
  ⟨"7", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"70", "National…", false, ["Am. - 19…"]⟩,
  ⟨"71", "National…", false, ["Am. - 19…"]⟩,
  ⟨"72", "Foot-and…", true, ["- spent"]⟩,
  ⟨"73", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"74", "National…", false, ["- rev. wit…"]⟩,
  ⟨"75", "Cattle H…", true, ["- supersed…"]⟩,
  ⟨"76", "National…", true, ["- rev. 196…"]⟩,
  ⟨"77", "Family A…", true, ["- spent"]⟩,
  ⟨"78", "National…", true, ["- rev. 196…"]⟩,
  ⟨"79", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["39", "4", "40", "41", "42", "44", "45", "46", "47", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent] := by decide +kernel
