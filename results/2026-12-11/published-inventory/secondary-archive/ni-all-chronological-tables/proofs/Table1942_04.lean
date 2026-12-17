import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"8", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"80", "National…", true, ["- spent"]⟩,
  ⟨"81", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"82", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"83", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"84", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "National…", true, ["- spent"]⟩,
  ⟨"87", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"88", "Undertak…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Specifie…", true, ["- spent"]⟩,
  ⟨"9", "Lough Ne…", true, ["- spent"]⟩,
  ⟨"90", "Exercise…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Lifting …", true, ["- expired"]⟩,
  ⟨"92", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"93", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"94", "National…", true, ["- spent"]⟩,
  ⟨"95", "Newry Po…", true, ["- spent"]⟩,
  ⟨"96", "Clearanc…", true, ["- spent"]⟩,
  ⟨"97", "National…", true, ["- spent"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["8", "80", "81", "83", "84", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent] := by decide +kernel
