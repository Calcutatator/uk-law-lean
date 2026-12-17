import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"172", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"175", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"176", "Health S…", true, ["- spent"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Local", true, []⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"180", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Health S…", true, ["- spent"]⟩,
  ⟨"182", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"183", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"184", "Ryegrass…", true, ["- rev. 195…"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Training…", true, ["- spent"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"191", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"192", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Waste of…", true, ["- spent"]⟩,
  ⟨"194", "National…", true, ["- rev. 195…"]⟩,
  ⟨"195", "National…", true, ["- rev. 197…"]⟩,
  ⟨"196", "National…", true, ["- rev. 197…"]⟩,
  ⟨"197", "National…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"199", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Health S…", false, ["- rev. 196…"]⟩,
  ⟨"20", "Electora…", true, ["- expired"]⟩,
  ⟨"200", "Malone T…", true, ["- expired"]⟩,
  ⟨"201", "Flax (Ge…", true, ["- spent"]⟩,
  ⟨"202", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"203", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"204", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"206", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

