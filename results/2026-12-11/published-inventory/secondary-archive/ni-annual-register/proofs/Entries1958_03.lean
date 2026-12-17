import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Superann…", false, []⟩,
  ⟨"208", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"209", "O. appoi…", false, []⟩,
  ⟨"21", "Swine Fe…", false, ["- rev. 195…"]⟩,
  ⟨"210", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"211", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"214", "General …", true, ["- rev. 196…"]⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"217", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Roads (S…", false, ["Am. - 19…"]⟩,
  ⟨"23", "Compulso…", false, ["- rev. 195…"]⟩,
  ⟨"24", "Rate of …", false, ["- rev. 195…"]⟩,
  ⟨"25", "Importat…", false, ["- expired"]⟩,
  ⟨"26", "Accredit…", false, ["- suspende…"]⟩,
  ⟨"27", "Local", false, []⟩,
  ⟨"28", "Aid to I…", false, ["- rev. 195…"]⟩,
  ⟨"29", "Motor Ve…", false, ["- rev. 196…"]⟩,
  ⟨"3", "Road Veh…", false, ["- rev. 197…"]⟩,
  ⟨"30", "Intermed…", false, ["- rev. 195…"]⟩,
  ⟨"31", "Primary …", false, ["- rev. No.…"]⟩,
  ⟨"32", "National…", false, ["Appl. wi…", "Mod. - 1…", "Arts. 2,…", "Art. 23 …", "Art. 25 …", "Sch. - a…"]⟩,
  ⟨"33", "Training…", true, ["- expired"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "O. Amdt.…", true, ["- rev. 197…"]⟩,
  ⟨"36", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Pensions…", false, ["- rev. 197…"]⟩,
  ⟨"40", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"41", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .local, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .local] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

