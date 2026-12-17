import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"14", "Butter S…", false, ["Am. - 19…"]⟩,
  ⟨"140", "College …", true, ["- rev. 197…"]⟩,
  ⟨"141", "Forest R…", true, ["- rev. 197…"]⟩,
  ⟨"142", "National…", true, ["- spent"]⟩,
  ⟨"143", "Water Re…", true, ["- rev. 199…"]⟩,
  ⟨"144", "Industri…", false, []⟩,
  ⟨"145", "Legal Ai…", false, []⟩,
  ⟨"146", "Seeds (R…", true, ["- rev. 199…"]⟩,
  ⟨"147", "Fodder P…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Cereal S…", true, ["- rev. 197…"]⟩,
  ⟨"149", "Beet See…", true, ["- rev. 197…"]⟩,
  ⟨"15", "\"Zebra\" …", true, ["- rev. 200…"]⟩,
  ⟨"150", "Oil and …", true, ["- rev. 197…"]⟩,
  ⟨"151", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"152", "Petty Se…", false, []⟩,
  ⟨"153", "Family A…", false, ["Order mo…"]⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Beef Mar…", true, ["- spent"]⟩,
  ⟨"156", "Electora…", false, []⟩,
  ⟨"157", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"159", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Domestic…", true, ["- rev. 197…"]⟩,
  ⟨"160", "National…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "Industri…", false, []⟩,
  ⟨"164", "National…", true, ["- spent"]⟩,
  ⟨"165", "National…", true, ["- rev. 197…"]⟩,
  ⟨"166", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"167", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Diseases…", false, []⟩,
  ⟨"169", "Diseases…", true, ["- rev. 198…"]⟩,
  ⟨"17", "National…", true, ["- spent"]⟩,
  ⟨"170", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"171", "Coroners…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Meetings…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Governme…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"176", "Preserva…", true, ["- rev. 197…"]⟩,
  ⟨"177", "Cheese (…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "171", "172", "173", "174", "175", "176", "177"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
