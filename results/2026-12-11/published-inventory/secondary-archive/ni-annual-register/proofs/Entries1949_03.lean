import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Local", true, []⟩,
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Local", true, []⟩,
  ⟨"21", "Public H…", true, ["- spent"]⟩,
  ⟨"210", "Ulster T…", true, ["- spent"]⟩,
  ⟨"211", "Royal Ul…", false, []⟩,
  ⟨"212", "Bacon In…", true, ["- expired"]⟩,
  ⟨"213", "Nurses (…", true, ["- spent"]⟩,
  ⟨"214", "Linen an…", false, []⟩,
  ⟨"215", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"216", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"217", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"218", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"219", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"220", "General …", true, ["- rev. 195…"]⟩,
  ⟨"221", "County C…", true, ["- spent"]⟩,
  ⟨"23", "Industri…", true, ["- spent"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Grass Se…", true, ["- rev. 195…"]⟩,
  ⟨"27", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"28", "Trunk Ro…", false, ["Am. - 19…"]⟩,
  ⟨"29", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"3", "Industri…", false, ["Am.- 196…"]⟩,
  ⟨"30", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"31", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"32", "Trunk Ro…", true, ["- expired"]⟩,
  ⟨"33", "Local Go…", true, ["- spent"]⟩,
  ⟨"34", "Control …", true, ["- spent"]⟩,
  ⟨"35", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"36", "Training…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"38", "General …", true, ["- rev. 194…"]⟩,
  ⟨"39", "Local Go…", true, ["- spent"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Health S…", true, ["- spent"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .spent, .spent, .noClassifiedEnding, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .local, .local, .local] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

