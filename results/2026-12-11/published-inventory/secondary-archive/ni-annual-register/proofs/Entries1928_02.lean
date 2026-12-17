import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"49", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Legitima…", true, ["- rev. 196…"]⟩,
  ⟨"58", "Sacks (C…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Fertilis…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "County C…", true, ["- expired"]⟩,
  ⟨"61", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Swine Fe…", true, ["- rev. 193…"]⟩,
  ⟨"66", "Acquisit…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Acquisit…", true, ["- spent"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "King's S…", true, ["- rev. 194…"]⟩,
  ⟨"7", "County S…", true, ["- rev. 195…"]⟩,
  ⟨"70", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"71", "Civil Se…", true, ["- spent"]⟩,
  ⟨"72", "Roads Im…", true, ["- spent"]⟩,
  ⟨"73", "Unemploy…", true, ["- expired"]⟩,
  ⟨"74", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"75", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"76", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Housing …", true, ["- spent"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "National…", true, ["- spent"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Petty Se…", true, ["- rev. 193…"]⟩,
  ⟨"84", "Superann…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .local, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .expired, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .local, .local, .spent, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "48" "49" = .lt := by decide +kernel

