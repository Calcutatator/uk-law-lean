import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"68", "Black Sc…", true, ["- spent"]⟩,
  ⟨"69", "Housing …", true, ["- expired"]⟩,
  ⟨"7", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"70", "Prisons …", true, ["- rev. 192…"]⟩,
  ⟨"71", "Public R…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Peace Pr…", true, ["- spent"]⟩,
  ⟨"73", "Petty Se…", true, ["- spent"]⟩,
  ⟨"74", "Weights …", true, ["- spent"]⟩,
  ⟨"75-97", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"9", "Medical …", true, ["- rev. 192…"]⟩,
  ⟨"98", "Resident…", true, ["- rev. S.R…"]⟩,
  ⟨"99", "Road Fun…", true, ["- rev. S.R…"]⟩
]
private def catalogueNumbers : List String := ["68", "69", "70", "71", "72", "73", "74", "9", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
