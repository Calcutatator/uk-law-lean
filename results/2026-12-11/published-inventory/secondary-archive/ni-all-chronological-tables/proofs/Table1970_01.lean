import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"140", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"141", "Stratifi…", true, ["- rev. 201…"]⟩,
  ⟨"142", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Ulster S…", false, []⟩,
  ⟨"144", "Food Hyg…", true, ["- rev. 199…"]⟩,
  ⟨"145", "Landing …", true, ["- rev. 198…"]⟩,
  ⟨"146", "Road Tra…", false, []⟩,
  ⟨"147", "Medicine…", false, []⟩,
  ⟨"148", "Teachers…", true, ["- spent"]⟩,
  ⟨"149", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"15", "Family A…", true, ["- spent"]⟩,
  ⟨"150", "Pharmace…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Nurses a…", true, ["- spent"]⟩,
  ⟨"152", "Nurses a…", true, ["- spent"]⟩,
  ⟨"153", "Roads (T…", true, ["- expired"]⟩,
  ⟨"154", "Housing …", true, ["- spent"]⟩,
  ⟨"155", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Fertilis…", true, ["- supersed…"]⟩,
  ⟨"157", "Police A…", false, []⟩,
  ⟨"158", "Police A…", false, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Local Go…", true, ["- spent"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"162", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"163", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"164", "Superann…", true, ["- spent"]⟩,
  ⟨"165", "Industri…", false, []⟩,
  ⟨"166", "Prison (…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Legal Ai…", false, []⟩,
  ⟨"168", "Housing …", true, ["- spent"]⟩,
  ⟨"169", "Livestoc…", false, []⟩,
  ⟨"17", "No Recor…", true, []⟩,
  ⟨"170", "Local", true, []⟩,
  ⟨"171", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"172", "National…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"176", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"177", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"178", "Explosiv…", true, ["- rev. 199…"]⟩,
  ⟨"179", "Legal Ai…", false, []⟩
]
private def catalogueNumbers : List String := ["140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "16", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "171", "172", "173", "174", "175", "176", "177", "178", "179"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .expired, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
