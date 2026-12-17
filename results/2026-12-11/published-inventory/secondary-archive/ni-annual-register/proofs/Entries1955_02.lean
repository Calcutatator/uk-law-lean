import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Ulster S…", false, []⟩,
  ⟨"172", "Exported…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Solicito…", true, ["- spent"]⟩,
  ⟨"175", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Civil Au…", true, ["- spent"]⟩,
  ⟨"177", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"178", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"179", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"18", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Fire Ser…", false, ["Appl. wi…", "Sch. am.…"]⟩,
  ⟨"182", "Fire Ser…", false, ["Sch. am.…"]⟩,
  ⟨"183", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"184", "General …", true, ["- spent"]⟩,
  ⟨"185", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"186", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"187", "Public H…", true, ["- spent"]⟩,
  ⟨"188", "Census o…", true, ["- expired"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "National…", true, ["- rev. 196…"]⟩,
  ⟨"190", "Housing …", true, ["- spent"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Iron and…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"195", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"196", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"197", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"198", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"199", "Gassing …", true, ["- rev. 196…"]⟩,
  ⟨"2", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "National…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"202", "Fertilis…", true, ["- rev. 196…"]⟩,
  ⟨"203", "Agricult…", true, ["- expired"]⟩,
  ⟨"21", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"22", "Agricult…", true, ["- expired"]⟩,
  ⟨"23", "Marketin…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .local, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .expired] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

