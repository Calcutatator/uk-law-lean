import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Family A…", true, ["- spent"]⟩,
  ⟨"172", "National…", true, ["- spent"]⟩,
  ⟨"173", "Health S…", true, ["- spent"]⟩,
  ⟨"174", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"175", "National…", true, ["- rev. 197…"]⟩,
  ⟨"176", "National…", true, ["- spent"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Local Go…", true, ["- expired"]⟩,
  ⟨"179", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"18", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Transpor…", true, ["- spent"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Milk and…", true, ["- rev. 195…"]⟩,
  ⟨"188", "Scutch M…", true, ["- spent"]⟩,
  ⟨"189", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"190", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"191", "Landing …", true, ["- rev. 197…"]⟩,
  ⟨"192", "National…", true, ["- rev. 195…"]⟩,
  ⟨"193", "Road Hau…", true, ["- spent"]⟩,
  ⟨"194", "Drainage…", true, ["- spent"]⟩,
  ⟨"195", "Training…", true, ["- spent"]⟩,
  ⟨"196", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"197", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"198", "General …", true, ["- rev. 195…"]⟩,
  ⟨"199", "National…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"202", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"203", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"204", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"206", "Road Veh…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

