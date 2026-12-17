import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"79", "National…", true, ["- spent"]⟩,
  ⟨"8", "Belfast …", true, ["- rev. 196…"]⟩,
  ⟨"80", "National…", true, ["- spent"]⟩,
  ⟨"81", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"82", "National…", true, ["- rev.1967…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .local, .local, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "46" "47" = .lt := by decide +kernel

