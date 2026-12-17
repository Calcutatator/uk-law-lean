import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"173", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"177", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"178", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "First-Ai…", true, ["- rev. 198…"]⟩,
  ⟨"181", "National…", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"182", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"183", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"185", "Housing …", true, ["- spent"]⟩,
  ⟨"186", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Food Sta…", true, ["- rev. 196…"]⟩,
  ⟨"188", "Mineral …", true, ["- rev. 196…"]⟩,
  ⟨"189", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Importat…", true, ["- expired"]⟩,
  ⟨"190", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"191", "Northern…", true, ["- expired"]⟩,
  ⟨"192", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"193", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"194", "National…", false, ["Am. - 19…"]⟩,
  ⟨"195", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Census o…", true, ["- expired"]⟩,
  ⟨"197", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"198", "County C…", true, ["- spent"]⟩,
  ⟨"199", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"2", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Betting …", true, ["- spent"]⟩,
  ⟨"200", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"201", "Sunday B…", true, ["- expired"]⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Food Sta…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Wholesal…", true, ["- rev. 196…"]⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "General …", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

