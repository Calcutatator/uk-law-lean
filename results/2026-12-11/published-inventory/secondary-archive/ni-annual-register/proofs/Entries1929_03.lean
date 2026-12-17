import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"50", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Teachers…", true, ["- spent"]⟩,
  ⟨"55", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"56", "Live Sto…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Recognit…", true, ["- rev. 193…"]⟩,
  ⟨"58", "Fisherie…", true, ["- rev. 196…"]⟩,
  ⟨"59", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"6", "Election…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Unemploy…", true, ["- spent"]⟩,
  ⟨"61", "Unemploy…", true, ["- expired"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Noxious …", true, ["- rev. SI …"]⟩,
  ⟨"69", "Housing …", true, ["- spent"]⟩,
  ⟨"7", "Dangerou…", true, ["- spent"]⟩,
  ⟨"70", "Local Go…", true, ["- spent"]⟩,
  ⟨"71", "Public B…", true, ["- expired"]⟩,
  ⟨"72", "Local", true, []⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Midwives…", true, ["- spent"]⟩,
  ⟨"76", "Noxious …", true, ["- spent"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Intoxica…", true, ["- expired"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Housing …", true, ["- rev. 193…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"82", "Diseases…", true, ["- rev. 193…"]⟩,
  ⟨"83", "Local", true, []⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .local, .local, .revocationRecorded, .local, .local, .local, .revocationRecorded, .spent, .spent, .spent, .expired, .local, .local, .local, .spent, .spent, .local, .expired, .local, .revocationRecorded, .local, .spent, .revocationRecorded, .local, .local, .local, .local] := by decide +kernel

example : compare "5" "50" = .lt := by decide +kernel

