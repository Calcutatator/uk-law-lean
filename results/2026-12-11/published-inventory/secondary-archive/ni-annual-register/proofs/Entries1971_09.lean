import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"53", "Federate…", false, []⟩,
  ⟨"54", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"55", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"56", "Exported…", true, ["- rev. 197…"]⟩,
  ⟨"57", "Exported…", false, []⟩,
  ⟨"58", "Agricult…", false, []⟩,
  ⟨"59", "Decimal …", false, []⟩,
  ⟨"6", "Roads (S…", false, ["Am. - 19…"]⟩,
  ⟨"60", "Pigs (Fe…", false, []⟩,
  ⟨"61", "Mycoplas…", true, ["- rev. 197…"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"68", "Welfare …", false, []⟩,
  ⟨"69", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"7", "Road Tra…", false, ["Am. - 19…"]⟩,
  ⟨"70", "Bee-Keep…", true, ["- spent"]⟩,
  ⟨"71", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Registra…", false, []⟩,
  ⟨"74", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"75", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"76", "Cattle H…", false, []⟩,
  ⟨"77", "Sheep He…", false, []⟩,
  ⟨"78", "Jurors (…", true, ["- spent"]⟩,
  ⟨"79", "Maintena…", false, []⟩,
  ⟨"8", "Exotic A…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "National…", true, ["- spent"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Ulster C…", true, ["- spent"]⟩,
  ⟨"85", "Pigs Mar…", false, []⟩,
  ⟨"86", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"87", "Family I…", false, []⟩,
  ⟨"88", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"89", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .local, .spent, .local, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local] := by decide +kernel

example : compare "52" "53" = .lt := by decide +kernel

