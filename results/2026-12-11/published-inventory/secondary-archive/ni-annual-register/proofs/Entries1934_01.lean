import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"17", "National…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Drainage…", true, ["- spent"]⟩,
  ⟨"19", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Housing …", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"25", "Drainage…", true, ["- spent"]⟩,
  ⟨"26", "Parliame…", true, ["- expired"]⟩,
  ⟨"27", "Agricult…", false, []⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"30", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"31", "King's S…", true, ["- expired"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Road Veh…", false, []⟩,
  ⟨"35", "County C…", true, ["- spent"]⟩,
  ⟨"36", "Teachers…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Docks Re…", true, ["- rev. 198…"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Sea-Fish…", true, ["- rev. 193…"]⟩,
  ⟨"4", "Mental T…", true, ["- rev. 194…"]⟩,
  ⟨"40", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"41", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Public B…", true, ["- spent"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Meeting …", true, ["- rev. 194…"]⟩,
  ⟨"47", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"48", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"49", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"5", "Civil Au…", true, ["- spent"]⟩,
  ⟨"50", "Sheep Di…", true, ["- spent"]⟩,
  ⟨"51", "Unemploy…", true, ["- spent"]⟩,
  ⟨"52", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .local, .spent, .local, .local, .local, .revocationRecorded, .spent, .expired, .noClassifiedEnding, .local, .local, .expired, .revocationRecorded, .expired, .local, .local, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .spent, .local] := by decide +kernel

example : compare "16" "17" = .lt := by decide +kernel

