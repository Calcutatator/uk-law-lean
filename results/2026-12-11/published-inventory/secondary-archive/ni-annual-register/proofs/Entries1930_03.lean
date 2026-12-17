import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"49", "Sheep Sc…", true, ["- rev. 195…"]⟩,
  ⟨"5", "Local Go…", true, ["- expired"]⟩,
  ⟨"50", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"51", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"52", "Parrots …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"54", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"55", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"56", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"57", "Motor Ca…", true, ["- rev. 193…"]⟩,
  ⟨"58", "Cinemato…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Heavy Mo…", true, ["- rev. 193…"]⟩,
  ⟨"6", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Teachers…", true, ["- spent"]⟩,
  ⟨"61", "Teachers…", true, ["- spent"]⟩,
  ⟨"62", "Staffing…", true, ["- rev. 193…"]⟩,
  ⟨"63", "Noxious …", true, ["- spent"]⟩,
  ⟨"64", "Contribu…", true, ["- spent"]⟩,
  ⟨"65", "Lights o…", true, ["- rev. 193…"]⟩,
  ⟨"66", "Bisulphi…", false, []⟩,
  ⟨"67", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"68", "Payment …", true, ["- rev. 193…"]⟩,
  ⟨"69", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"7", "Trade Sc…", true, ["- rev. 193…"]⟩,
  ⟨"70", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"71", "Corporal…", true, ["- spent"]⟩,
  ⟨"72", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"73", "Forms (P…", true, ["- rev. 196…"]⟩,
  ⟨"74", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"75", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"81", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"82", "Guardian…", true, ["- spent"]⟩,
  ⟨"83", "Public B…", true, ["- spent"]⟩,
  ⟨"84", "Urban Di…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded] := by decide +kernel

example : compare "48" "49" = .lt := by decide +kernel

