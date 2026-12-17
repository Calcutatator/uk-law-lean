import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"143", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"144", "Transit …", true, ["- rev. 198…"]⟩,
  ⟨"145", "Local Go…", true, ["- spent"]⟩,
  ⟨"146", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Milk Rec…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"149", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Ionising…", false, []⟩,
  ⟨"150", "Caravans…", false, []⟩,
  ⟨"151", "Caravan …", false, []⟩,
  ⟨"152", "Existing…", false, []⟩,
  ⟨"153", "Existing…", false, []⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Manageme…", true, ["- spent"]⟩,
  ⟨"157", "Petty Se…", true, ["- spent"]⟩,
  ⟨"158", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"159", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"16", "Ionising…", false, []⟩,
  ⟨"160", "Game Pre…", true, ["- expired"]⟩,
  ⟨"161", "Game Pre…", true, ["- expired"]⟩,
  ⟨"162", "Slaughte…", false, ["Am.- 197…", "Reg. 2 a…", "Reg. 6 a…", "Regs. 15…", "Reg. 32 …"]⟩,
  ⟨"163", "Mental H…", false, []⟩,
  ⟨"164", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"167", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Ionising…", false, []⟩,
  ⟨"170", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"171", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Ice-Crea…", true, ["- rev. 196…"]⟩,
  ⟨"173", "Mental P…", true, ["- rev. 198…"]⟩,
  ⟨"174", "Ulster S…", false, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Diseases…", false, ["Saved - …", "Art. 4 e…", "Art. 6 e…"]⟩,
  ⟨"179", "Slaughte…", true, ["- spent"]⟩,
  ⟨"18", "Ionising…", false, []⟩,
  ⟨"180", "Lifting …", false, ["- rev. wit…"]⟩,
  ⟨"181", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Marketin…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "161", "162", "163", "164", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "176", "178", "179", "18", "180", "181", "183"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
