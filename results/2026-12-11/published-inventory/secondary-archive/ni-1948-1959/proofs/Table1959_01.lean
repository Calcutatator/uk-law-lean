import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"140", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"141", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"142", "National…", true, ["- rev. 196…"]⟩,
  ⟨"143", "National…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Special …", true, ["- rev. 195…"]⟩,
  ⟨"150", "Pharmace…", true, ["- spent"]⟩,
  ⟨"151", "Health S…", true, ["- spent"]⟩,
  ⟨"152", "Turkey S…", true, ["- rev. 197…"]⟩,
  ⟨"153", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"154", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"156", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"157", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"158", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"159", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"16", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"160", "Special …", true, ["- rev. 196…"]⟩,
  ⟨"161", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"162", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"163", "Premium …", true, ["- rev. 196…"]⟩,
  ⟨"164", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Petty Se…", true, ["- spent"]⟩,
  ⟨"166", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"167", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"17", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Local", true, []⟩,
  ⟨"171", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Marketin…", true, ["- spent"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Black Sc…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Roads (S…", false, ["Am. - 19…", "Sch. 2 r…"]⟩,
  ⟨"176", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Northern…", true, ["- expired"]⟩,
  ⟨"178", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"18", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"181", "Census o…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "142", "143", "144", "145", "146", "147", "148", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "166", "167", "169", "17", "172", "173", "174", "175", "176", "178", "179", "18", "180", "181"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel
