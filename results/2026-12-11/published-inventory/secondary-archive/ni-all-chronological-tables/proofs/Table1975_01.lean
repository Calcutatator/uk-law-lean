import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"140", "Misuse o…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"141", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Coroners…", false, []⟩,
  ⟨"143", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"144", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"145", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"148", "Industri…", false, []⟩,
  ⟨"149", "Medicine…", false, []⟩,
  ⟨"15", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"150", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"152", "Seeds (R…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Medicine…", false, []⟩,
  ⟨"154", "Pensions…", false, ["Am. - 19…"]⟩,
  ⟨"155", "Pensions…", false, []⟩,
  ⟨"156", "Gas (Met…", true, ["- rev. 198…"]⟩,
  ⟨"157", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Friendly…", true, ["- rev. 197…"]⟩,
  ⟨"159", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"160", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"162", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"163", "Londonde…", false, []⟩,
  ⟨"164", "Mycoplas…", true, ["- spent"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Local", true, []⟩,
  ⟨"167", "Shipbuil…", false, ["- rev. wit…"]⟩,
  ⟨"168", "Shipbuil…", false, ["- rev. wit…"]⟩,
  ⟨"169", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"17", "Juries (…", false, []⟩,
  ⟨"170", "Local", true, []⟩,
  ⟨"171", "Industri…", false, []⟩,
  ⟨"172", "Housing …", false, []⟩,
  ⟨"173", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"174", "Industri…", false, []⟩,
  ⟨"175", "Industri…", false, []⟩,
  ⟨"176", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"177", "Election…", false, []⟩,
  ⟨"178", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"18", "Local Go…", false, ["Reg. 2 s…"]⟩,
  ⟨"180", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"181", "Ulster C…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "142", "143", "144", "145", "147", "148", "15", "150", "151", "152", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "167", "168", "169", "17", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
