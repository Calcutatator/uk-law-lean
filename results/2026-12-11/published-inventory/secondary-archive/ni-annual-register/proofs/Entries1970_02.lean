import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"172", "National…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"176", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"177", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"178", "Explosiv…", true, ["- rev. 199…"]⟩,
  ⟨"179", "Legal Ai…", false, []⟩,
  ⟨"18", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"180", "Electric…", true, ["- rev. SI …"]⟩,
  ⟨"181", "Health S…", false, []⟩,
  ⟨"182", "Census o…", true, ["- rev. 198…"]⟩,
  ⟨"183", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"184", "Legal Ad…", false, ["Am.- 197…"]⟩,
  ⟨"185", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"186", "Health S…", true, ["- spent"]⟩,
  ⟨"187", "Family A…", true, ["- spent"]⟩,
  ⟨"188", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"191", "Industri…", false, []⟩,
  ⟨"192", "Industri…", false, []⟩,
  ⟨"193", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"194", "Cream Re…", false, ["Am.- 197…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 r…", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …"]⟩,
  ⟨"195", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"196", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"198", "Civil Au…", true, ["- spent"]⟩,
  ⟨"199", "Foul Hoo…", true, ["- rev. 197…"]⟩,
  ⟨"2", "Costs in…", true, ["- spent"]⟩,
  ⟨"20", "Mineral …", false, ["Am.- 197…", "Reg. 5 s…", "Reg. 6 a…"]⟩,
  ⟨"200", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Legal Ai…", false, []⟩,
  ⟨"202", "Industri…", false, []⟩,
  ⟨"203", "Royal Ul…", false, []⟩,
  ⟨"204", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"205", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"206", "Diseases…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

