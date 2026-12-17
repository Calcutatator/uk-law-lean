import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"173", "Electora…", true, ["- spent"]⟩,
  ⟨"174", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"175", "Agricult…", true, ["- spent"]⟩,
  ⟨"176", "Road Veh…", false, []⟩,
  ⟨"177", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"178", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"179", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"18", "County C…", true, ["- spent"]⟩,
  ⟨"180", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Census o…", true, ["- expired"]⟩,
  ⟨"182", "Agricult…", false, ["Am.- 195…"]⟩,
  ⟨"183", "Bakehous…", true, ["- expired"]⟩,
  ⟨"184", "Headage …", true, ["- expired"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Fertilis…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Housing …", true, ["- spent"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"19", "Order in…", true, ["- spent"]⟩,
  ⟨"190", "General …", true, ["- spent"]⟩,
  ⟨"191", "Civil Au…", true, ["- spent"]⟩,
  ⟨"192", "Transpor…", true, ["- spent"]⟩,
  ⟨"193", "County C…", true, ["- spent"]⟩,
  ⟨"194", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"195", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"196", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Health S…", true, ["- spent"]⟩,
  ⟨"199", "Civil Au…", true, ["- spent"]⟩,
  ⟨"2", "Employme…", false, []⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Wholesal…", true, ["- rev. 196…"]⟩,
  ⟨"206", "Readymad…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .expired, .expired, .local, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .local, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

