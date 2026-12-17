import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Census o…", true, ["- spent"]⟩,
  ⟨"208", "Poultry …", false, ["- rev. wit…"]⟩,
  ⟨"209", "Family A…", true, ["- spent"]⟩,
  ⟨"21", "Importat…", false, ["- expired"]⟩,
  ⟨"210", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"211", "National…", true, ["- spent"]⟩,
  ⟨"212", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Voluntar…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Health S…", true, ["- spent"]⟩,
  ⟨"215", "Business…", true, ["- rev. 199…"]⟩,
  ⟨"216", "National…", true, ["- supersed…"]⟩,
  ⟨"217", "Housing …", true, ["- spent"]⟩,
  ⟨"218", "Housing …", true, ["- expired"]⟩,
  ⟨"22", "Local", false, []⟩,
  ⟨"23", "Accredit…", false, ["- spent"]⟩,
  ⟨"24", "Health S…", false, ["- rev. 196…"]⟩,
  ⟨"25", "Royal Ul…", false, ["- rev. 196…"]⟩,
  ⟨"26", "Tubercul…", false, ["- rev. 199…"]⟩,
  ⟨"27", "Educatio…", false, ["- rev. 196…"]⟩,
  ⟨"28", "Election…", false, ["Rules 2,…", "Rule 4 s…", "Rule 5 a…", "Rule 5A …", "Rules 6 …", "Schs. A,…"]⟩,
  ⟨"29", "Foyle Ar…", false, ["- expired"]⟩,
  ⟨"3", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"30", "Foyle Ar…", false, ["- rev. 196…"]⟩,
  ⟨"31", "Tubercul…", false, ["- rev. 199…"]⟩,
  ⟨"32", "Laundry …", false, ["- rev. 196…"]⟩,
  ⟨"33", "Milk Rec…", false, ["- rev. 197…"]⟩,
  ⟨"34", "Poisons …", false, ["- spent"]⟩,
  ⟨"35", "Poisons …", false, ["- rev. 196…"]⟩,
  ⟨"36", "Fertilis…", false, ["- rev. wit…"]⟩,
  ⟨"37", "Family A…", false, ["- spent"]⟩,
  ⟨"38", "National…", false, ["- spent"]⟩,
  ⟨"39", "National…", false, ["- spent"]⟩,
  ⟨"4", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"40", "Brucello…", false, ["- rev. 196…"]⟩,
  ⟨"41", "Meat Shi…", false, ["Am.- 197…", "Regs. 3 …", "Reg. 21 …", "Third an…"]⟩,
  ⟨"42", "Training…", true, ["- expired"]⟩,
  ⟨"43", "Betting …", false, []⟩,
  ⟨"44", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Non-ferr…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .expired, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

