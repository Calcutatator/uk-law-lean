import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"17", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"21", "Motor Ve…", true, ["- rev. 194…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"24", "Staffing…", true, ["- rev 1934…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Petroleu…", true, ["- rev. 194…"]⟩,
  ⟨"28", "Technolo…", true, ["- spent"]⟩,
  ⟨"29", "Excheque…", true, ["- rev. 195…"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Ulster 3…", true, ["- rev. 195…"]⟩,
  ⟨"31", "Portal I…", true, ["- rev. 193…"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Port San…", true, ["- rev. 194…"]⟩,
  ⟨"35", "Educatio…", true, ["- rev. 194…"]⟩,
  ⟨"36", "Weights …", true, ["- spent"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Ulster S…", true, ["- rev. 194…"]⟩,
  ⟨"39", "Church T…", true, ["- rev. 195…"]⟩,
  ⟨"4", "Company:…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Road Veh…", false, ["Am. - 19…"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"45", "Portal I…", true, ["- spent"]⟩,
  ⟨"46", "Musk Rat…", false, []⟩,
  ⟨"47", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .local, .revocationRecorded, .spent, .noClassifiedEnding, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

