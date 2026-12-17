import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"172", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"173", "National…", true, ["- spent"]⟩,
  ⟨"174", "Motor Ve…", true, ["- rev. 194…"]⟩,
  ⟨"175", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"176", "Workmen'…", true, ["- spent"]⟩,
  ⟨"177", "Fire Pre…", true, ["- spent"]⟩,
  ⟨"178", "National…", true, ["- spent"]⟩,
  ⟨"179", "Bacon In…", true, ["- expired"]⟩,
  ⟨"18", "Landlord…", true, ["- spent"]⟩,
  ⟨"180", "Public S…", true, ["- spent"]⟩,
  ⟨"181", "Injury W…", true, ["- rev. 195…"]⟩,
  ⟨"182", "Injury W…", true, ["- rev. 195…"]⟩,
  ⟨"183", "Dyeing a…", true, ["- expired"]⟩,
  ⟨"184", "National…", true, ["- spent"]⟩,
  ⟨"185", "National…", true, ["- expired"]⟩,
  ⟨"186", "Exported…", true, ["- expired"]⟩,
  ⟨"187", "Public S…", true, ["- spent"]⟩,
  ⟨"188", "Factorie…", true, ["- spent"]⟩,
  ⟨"189", "Civil De…", true, ["- expired"]⟩,
  ⟨"19", "Railways…", true, ["- spent"]⟩,
  ⟨"190", "Factorie…", true, ["- spent"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"193", "National…", true, ["- spent"]⟩,
  ⟨"194", "Parliame…", true, ["- expired"]⟩,
  ⟨"195", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"196", "Unemploy…", true, ["- spent"]⟩,
  ⟨"197", "Food (Ho…", true, ["- expired"]⟩,
  ⟨"198", "Public S…", true, ["- spent"]⟩,
  ⟨"199", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Factorie…", true, ["- rev. 194…"]⟩,
  ⟨"201", "Motor Ve…", true, ["- rev. 194…"]⟩,
  ⟨"202", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"203", "Exercise…", true, ["- spent"]⟩,
  ⟨"204", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"205", "Egg Mark…", true, ["- rev. 195…"]⟩,
  ⟨"206", "Grass Se…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .expired, .expired, .spent, .spent, .expired, .spent, .spent, .local, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .expired, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

