import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"136", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"15", "Housing,…", true, ["- rev. 193…"]⟩,
  ⟨"16", "Probatio…", true, ["- spent"]⟩,
  ⟨"17", "Methylat…", true, ["- rev. 195…"]⟩,
  ⟨"18", "Civil Se…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Vehicle …", true, ["- rev. 198…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Housing …", true, ["- rev. 192…"]⟩,
  ⟨"23", "Residuar…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Swine Fe…", true, ["- rev. 192…"]⟩,
  ⟨"27", "Licensin…", true, ["- rev. 197…"]⟩,
  ⟨"28", "Lights o…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Entertai…", true, ["- spent"]⟩,
  ⟨"33", "Resident…", true, ["- rev. 193…"]⟩,
  ⟨"34", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"35", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"36", "National…", true, ["- rev. 193…"]⟩,
  ⟨"37", "First-ai…", true, ["- rev. 193…"]⟩,
  ⟨"38", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"39", "Jury: Re…", true, ["- rev. 194…"]⟩,
  ⟨"4", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Staffing…", true, ["- rev. 193…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Fertilis…", true, ["- rev. 193…"]⟩,
  ⟨"44", "Self-Ind…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"48", "Old Age …", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .expired] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

