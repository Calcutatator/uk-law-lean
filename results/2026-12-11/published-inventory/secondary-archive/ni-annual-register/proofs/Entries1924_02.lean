import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"66", "Heavy Mo…", true, ["- rev. 193…"]⟩,
  ⟨"67", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"68", "Technica…", true, ["- rev. 192…"]⟩,
  ⟨"69", "Under Sh…", true, ["- spent"]⟩,
  ⟨"7", "Local Go…", true, ["- spent"]⟩,
  ⟨"70", "Grant in…", true, ["- expired"]⟩,
  ⟨"71", "Educatio…", true, ["- spent"]⟩,
  ⟨"72", "No Detai…", true, []⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"75", "No Detai…", true, []⟩,
  ⟨"76", "Local Au…", true, ["- rev. 192…"]⟩,
  ⟨"77", "Marketin…", true, ["- rev. 192…"]⟩,
  ⟨"78", "Road Veh…", true, ["- spent"]⟩,
  ⟨"79", "Gas Mete…", true, ["- rev. 196…"]⟩,
  ⟨"8", "Cinemato…", true, ["- rev. 193…"]⟩,
  ⟨"80", "No Detai…", true, []⟩,
  ⟨"81", "Constabu…", true, ["- spent"]⟩,
  ⟨"82", "National…", true, ["- spent"]⟩,
  ⟨"83", "Electric…", true, ["- rev. 193…"]⟩,
  ⟨"84", "Industri…", false, []⟩,
  ⟨"85", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"86", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"87", "National…", true, ["- rev. 193…"]⟩,
  ⟨"88", "National…", true, ["- spent"]⟩,
  ⟨"89", "National…", true, ["- rev. 193…"]⟩,
  ⟨"9", "Gas, Pay…", true, ["- expired"]⟩,
  ⟨"90", "National…", true, ["- spent"]⟩,
  ⟨"91", "No Detai…", true, []⟩,
  ⟨"92", "National…", true, ["- rev. 193…"]⟩,
  ⟨"93", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"94", "Industri…", true, ["- rev. 192…"]⟩,
  ⟨"95", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"96", "Payments…", true, ["- rev. 192…"]⟩,
  ⟨"97", "No Detai…", true, []⟩,
  ⟨"98", "National…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Unemploy…", true, ["- rev. 192…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .spent, .italicWithoutClassifiedEnding, .local, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "65" "66" = .lt := by decide +kernel

