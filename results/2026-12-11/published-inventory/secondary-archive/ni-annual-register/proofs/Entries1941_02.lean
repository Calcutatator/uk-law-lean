import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Special …", true, ["- spent"]⟩,
  ⟨"174", "Defence …", true, ["- spent"]⟩,
  ⟨"175", "Temporar…", true, []⟩,
  ⟨"176", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Local", true, []⟩,
  ⟨"179", "Tillage …", true, ["- spent"]⟩,
  ⟨"18", "Temporar…", true, []⟩,
  ⟨"180", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"181", "Agricult…", true, ["- spent"]⟩,
  ⟨"182", "Workmen'…", true, ["- spent"]⟩,
  ⟨"183", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"184", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"185", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"186", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"187", "Bacon In…", true, ["- expired"]⟩,
  ⟨"188", "Fire Pre…", true, ["- spent"]⟩,
  ⟨"189", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Temporar…", true, []⟩,
  ⟨"190", "National…", true, ["- spent"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Roads Ve…", true, ["- rev. 194…"]⟩,
  ⟨"194", "Standing…", true, ["- spent"]⟩,
  ⟨"195", "Public U…", true, ["- rev. 194…"]⟩,
  ⟨"196", "Local", true, []⟩,
  ⟨"197", "Clogher …", true, ["- spent"]⟩,
  ⟨"198", "Methodis…", true, ["- expired"]⟩,
  ⟨"199", "Ministri…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Temporar…", true, []⟩,
  ⟨"200", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"201", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"202", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"203", "Joint Mi…", true, ["- spent"]⟩,
  ⟨"204", "Joint Mi…", true, ["- spent"]⟩,
  ⟨"205", "Exported…", true, ["- expired"]⟩,
  ⟨"206", "Factorie…", true, ["- rev. 195…"]⟩,
  ⟨"207", "Workmen'…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .local, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .expired, .spent, .expired, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

