import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"145", "Fertilis…", true, ["- rev. 196…"]⟩,
  ⟨"146", "National…", true, ["- spent"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "National…", true, ["- spent"]⟩,
  ⟨"15", "Family A…", true, ["- rev. 199…"]⟩,
  ⟨"150", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "National…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"158", "National…", true, ["- rev. 197…"]⟩,
  ⟨"159", "Marketin…", true, ["- spent"]⟩,
  ⟨"16", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"160", "Food Sta…", false, ["Am. - 19…", "Reg. 2 a…", "Regs. 2A…", "Reg. 6 a…", "Reg. 7 a…", "Sch. am.…"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Road Veh…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Offals i…", true, ["- rev. 198…"]⟩,
  ⟨"166", "National…", false, []⟩,
  ⟨"167", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Factorie…", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"171", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"173", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"177", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"178", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "First-Ai…", true, ["- rev. 198…"]⟩,
  ⟨"181", "National…", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"182", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"183", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"185", "Housing …", true, ["- spent"]⟩,
  ⟨"186", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Food Sta…", true, ["- rev. 196…"]⟩,
  ⟨"188", "Mineral …", true, ["- rev. 196…"]⟩,
  ⟨"189", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Importat…", true, ["- expired"]⟩,
  ⟨"190", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"191", "Northern…", true, ["- expired"]⟩,
  ⟨"192", "Petty Se…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["145", "149", "15", "150", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "164", "165", "166", "167", "168", "170", "171", "172", "173", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "192"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
