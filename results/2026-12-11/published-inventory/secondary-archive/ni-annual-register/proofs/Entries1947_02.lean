import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Jurors' …", true, ["- spent"]⟩,
  ⟨"173", "Public H…", true, ["- spent"]⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Order Ap…", true, ["- spent"]⟩,
  ⟨"177", "Tillage …", true, ["- expired"]⟩,
  ⟨"178", "Public H…", true, ["- spent"]⟩,
  ⟨"179", "Housing …", true, ["- expired"]⟩,
  ⟨"18", "Baking W…", true, ["- spent"]⟩,
  ⟨"180", "Local", true, []⟩,
  ⟨"181", "Bacon In…", true, ["- expired"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Minute o…", true, ["- spent"]⟩,
  ⟨"185", "National…", true, ["- spent"]⟩,
  ⟨"186", "Public H…", true, ["- spent"]⟩,
  ⟨"187", "Order ma…", true, ["- rev. 195…"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Health A…", true, ["- rev. 194…"]⟩,
  ⟨"190", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"191", "Malone T…", true, ["- expired"]⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Fishery …", true, ["- rev. 195…"]⟩,
  ⟨"194", "Tillage …", true, ["- spent"]⟩,
  ⟨"195", "Regulati…", true, ["- spent"]⟩,
  ⟨"196", "Permits …", true, ["- expired"]⟩,
  ⟨"197", "County S…", true, ["- spent"]⟩,
  ⟨"198", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"199", "Birth Ce…", true, ["- rev. 196…"]⟩,
  ⟨"2", "Rate of …", true, ["- spent"]⟩,
  ⟨"20", "Health a…", true, ["- spent"]⟩,
  ⟨"200", "Fishery …", true, ["- spent"]⟩,
  ⟨"201", "Intoxica…", false, []⟩,
  ⟨"202", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"203", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"204", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"205", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"206", "Fire Ser…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .spent, .local, .revocationRecorded, .spent, .expired, .spent, .expired, .spent, .local, .expired, .local, .local, .spent, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .local, .revocationRecorded, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

