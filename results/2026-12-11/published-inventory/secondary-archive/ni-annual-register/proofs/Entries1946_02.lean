import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Dressmak…", true, ["- rev. 194…"]⟩,
  ⟨"172", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"173", "Shirt Ma…", true, ["- rev. 194…"]⟩,
  ⟨"174", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"175", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"176", "National…", true, ["- spent"]⟩,
  ⟨"177", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"178", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"179", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"18", "Emergenc…", true, ["- spent"]⟩,
  ⟨"180", "Unemploy…", true, ["- spent"]⟩,
  ⟨"181", "Port San…", true, ["- rev. 194…"]⟩,
  ⟨"182", "Tillage …", true, ["- spent"]⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"185", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"186", "Readymad…", true, ["- rev. 194…"]⟩,
  ⟨"187", "Disabled…", true, ["- rev. 196…"]⟩,
  ⟨"188", "Unemploy…", true, ["- spent"]⟩,
  ⟨"189", "Superann…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Civil En…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- spent"]⟩,
  ⟨"192", "Governme…", true, ["- expired"]⟩,
  ⟨"193", "Document…", true, ["- spent"]⟩,
  ⟨"194", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"195", "Brush an…", true, ["- spent"]⟩,
  ⟨"196", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Intoxica…", false, ["Am. - 19…"]⟩,
  ⟨"198", "Public H…", false, []⟩,
  ⟨"199", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Baking W…", true, ["- spent"]⟩,
  ⟨"202", "Dog Race…", false, []⟩,
  ⟨"203", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"204", "Bacon In…", true, ["- expired"]⟩,
  ⟨"205", "Housing …", true, ["- spent"]⟩,
  ⟨"206", "Linen an…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .spent, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .local, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

