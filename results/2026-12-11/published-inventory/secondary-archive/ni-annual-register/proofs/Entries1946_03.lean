import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Rate of …", true, ["- rev. 194…"]⟩,
  ⟨"208", "Exported…", true, ["- expired"]⟩,
  ⟨"209", "Local Go…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Electora…", true, ["- expired"]⟩,
  ⟨"210", "King's S…", true, ["- expired"]⟩,
  ⟨"211", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"212", "Retail B…", true, []⟩,
  ⟨"213", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"214", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"215", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"216", "Industri…", true, ["- spent"]⟩,
  ⟨"217", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"218", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"219", "Paper Bo…", true, ["- rev. 194…"]⟩,
  ⟨"22", "Road Veh…", true, ["- spent"]⟩,
  ⟨"220", "Essentia…", true, ["- spent"]⟩,
  ⟨"221", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"222", "National…", true, ["- spent"]⟩,
  ⟨"223", "Increase…", true, ["- rev. 194…"]⟩,
  ⟨"224", "Suppleme…", true, ["- spent"]⟩,
  ⟨"225", "Unemploy…", true, ["- spent"]⟩,
  ⟨"226", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "National…", true, ["- spent"]⟩,
  ⟨"229", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"23", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Family A…", true, ["- spent"]⟩,
  ⟨"25", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"26", "Public H…", true, ["- spent"]⟩,
  ⟨"27", "Public H…", true, ["- spent"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"30", "Binder T…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Disabled…", false, ["Am. - 19…"]⟩,
  ⟨"32", "County C…", true, ["- spent"]⟩,
  ⟨"33", "Wages Co…", true, ["- rev. by …"]⟩,
  ⟨"34", "Wages Co…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Undertak…", true, ["- spent"]⟩,
  ⟨"36", "Preventi…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .expired, .revocationRecorded, .expired, .expired, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

