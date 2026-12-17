import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"146", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"149", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "National…", true, ["- rev. 196…"]⟩,
  ⟨"152", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"153", "General …", true, ["- rev. 196…"]⟩,
  ⟨"154", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"155", "Electora…", true, ["- spent"]⟩,
  ⟨"156", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Superann…", false, []⟩,
  ⟨"158", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"159", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Milk (Pr…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Bovine T…", true, ["- rev. 199…"]⟩,
  ⟨"162", "Milk Mar…", false, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"165", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"166", "Poultry …", false, []⟩,
  ⟨"167", "Roads (S…", false, ["Am. -196…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"17", "Resident…", false, ["Am. - 19…"]⟩,
  ⟨"170", "Belfast …", true, ["- spent"]⟩,
  ⟨"171", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Preserva…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Housing …", true, ["- spent"]⟩,
  ⟨"176", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"178", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Northern…", true, ["- spent"]⟩,
  ⟨"180", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"181", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"183", "Carrickf…", true, ["- spent"]⟩,
  ⟨"184", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"185", "5% Ulste…", false, ["- rev. wit…"]⟩,
  ⟨"186", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Control …", false, ["Am. - 19…"]⟩,
  ⟨"188", "Factorie…", true, ["- spent"]⟩,
  ⟨"189", "Game Pre…", true, ["- expired"]⟩,
  ⟨"19", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"190", "Diseases…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["146", "147", "148", "149", "151", "152", "153", "155", "156", "157", "158", "159", "160", "161", "162", "164", "165", "166", "167", "169", "17", "171", "172", "173", "174", "175", "177", "178", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "19", "190"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
