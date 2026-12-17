import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Planning…", true, ["- spent"]⟩,
  ⟨"136", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"139", "Ancient …", true, ["- spent"]⟩,
  ⟨"14", "Removal …", true, ["- spent"]⟩,
  ⟨"140", "Company:…", true, ["- spent"]⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"16", "Trade Sc…", true, ["- rev. 194…"]⟩,
  ⟨"17", "National…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"19", "Meat Reg…", false, []⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Electric…", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Local Go…", true, ["- spent"]⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "National…", true, ["- spent"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"31", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"32", "Sheep Di…", true, ["- rev. 195…"]⟩,
  ⟨"33", "Fisherie…", true, ["- expired"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Transit …", true, ["- rev. 198…"]⟩,
  ⟨"36", "Unemploy…", true, ["- spent"]⟩,
  ⟨"37", "Unemploy…", true, ["- spent"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Public H…", true, ["- spent"]⟩,
  ⟨"4", "Black Sc…", true, ["- rev. 193…"]⟩,
  ⟨"40", "Unemploy…", true, ["- spent"]⟩,
  ⟨"41", "National…", true, ["- rev. 193…"]⟩,
  ⟨"42", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"43", "National…", true, ["- rev. 193…"]⟩,
  ⟨"44", "King's S…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .spent, .local, .local, .local, .local, .local, .spent, .local, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .local, .revocationRecorded, .spent, .spent, .local, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

