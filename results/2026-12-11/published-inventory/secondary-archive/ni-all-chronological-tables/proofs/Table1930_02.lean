import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"84", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"85", "Housing:…", true, ["- spent"]⟩,
  ⟨"86", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Drainage…", true, ["- spent"]⟩,
  ⟨"90", "National…", true, ["- rev. 193…"]⟩,
  ⟨"91", "Union Ac…", true, ["- spent"]⟩,
  ⟨"92", "Prisons:…", true, ["- spent"]⟩,
  ⟨"93", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"94", "Road Tra…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Lights o…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"98", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"99", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "72", "73", "74", "75", "79", "80", "81", "82", "84", "85", "90", "91", "92", "93", "94", "96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
