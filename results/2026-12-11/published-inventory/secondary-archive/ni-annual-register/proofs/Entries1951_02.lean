import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Audit: E…", true, ["- spent"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"174", "National…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"176", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"177", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"178", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"18", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"181", "National…", true, ["- rev. 196…"]⟩,
  ⟨"182", "National…", true, ["- spent"]⟩,
  ⟨"183", "Family A…", true, ["- rev. 199…"]⟩,
  ⟨"184", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"185", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"186", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"187", "Civil Au…", true, ["- spent"]⟩,
  ⟨"188", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"189", "Milk Reg…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Parliame…", true, ["- supersed…"]⟩,
  ⟨"190", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"191", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"192", "General …", true, ["- spent"]⟩,
  ⟨"193", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"194", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"195", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Health S…", true, ["- spent"]⟩,
  ⟨"197", "Governme…", true, ["- spent"]⟩,
  ⟨"198", "Governme…", true, ["- spent"]⟩,
  ⟨"199", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Milk and…", true, ["- rev. 195…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"203", "Transpor…", true, ["- spent"]⟩,
  ⟨"204", "Public S…", false, ["- rev. wit…"]⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "Utility …", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

