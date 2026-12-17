import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Petty Se…", true, ["- spent"]⟩,
  ⟨"142", "National…", true, ["- rev. 200…"]⟩,
  ⟨"143", "National…", true, ["- rev. 197…"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Industri…", false, ["Am.- 196…", "Appl. wi…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"146", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"147", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Bee Pest…", false, ["- rev. 196…"]⟩,
  ⟨"150", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"152", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Health S…", true, ["- spent"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Dried Mi…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Royal Ul…", false, []⟩,
  ⟨"159", "Ulster S…", false, []⟩,
  ⟨"16", "Factorie…", false, ["- rev. 199…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"166", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Protecti…", false, []⟩,
  ⟨"169", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"170", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"171", "Drugs (P…", true, ["- spent"]⟩,
  ⟨"172", "Bread an…", true, ["- rev. 198…"]⟩,
  ⟨"173", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Charitie…", false, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Northern…", true, ["- expired"]⟩,
  ⟨"177", "Housing …", true, ["- spent"]⟩,
  ⟨"178", "Rate of …", true, ["- spent"]⟩,
  ⟨"179", "Lands Tr…", false, []⟩,
  ⟨"18", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"180", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"181", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"182", "Mineral …", true, ["- rev. 196…"]⟩,
  ⟨"183", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Sunday B…", true, ["- expired"]⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"190", "Census o…", true, ["- expired"]⟩,
  ⟨"191", "Lands Tr…", false, ["Am.- 197…", "Mod. - 1…", "Art. 2 a…", "Art. 4 a…", "Art. 9 a…"]⟩
]
private def catalogueNumbers : List String := ["141", "142", "143", "145", "146", "147", "149", "15", "150", "151", "152", "153", "155", "156", "158", "159", "16", "164", "165", "166", "168", "169", "17", "170", "171", "172", "173", "174", "177", "178", "179", "18", "180", "181", "182", "183", "184", "19", "190", "191"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding] := by decide +kernel
