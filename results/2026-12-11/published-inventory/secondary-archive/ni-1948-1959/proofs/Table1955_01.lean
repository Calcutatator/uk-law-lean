import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Acreage …", true, ["- spent"]⟩,
  ⟨"148", "Valuatio…", true, ["- rev. 196…"]⟩,
  ⟨"149", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"15", "National…", true, ["- spent"]⟩,
  ⟨"150", "Game Pre…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"152", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"153", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"154", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Health S…", true, ["- rev. No.…"]⟩,
  ⟨"157", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Transpor…", true, ["- spent"]⟩,
  ⟨"159", "Agricult…", true, ["- expired"]⟩,
  ⟨"16", "O. amend…", true, ["- spent"]⟩,
  ⟨"160", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"161", "Summary …", false, []⟩,
  ⟨"162", "Bacon In…", true, ["- expired"]⟩,
  ⟨"163", "Supreme …", true, ["- expired"]⟩,
  ⟨"164", "National…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Malone T…", true, ["- expired"]⟩,
  ⟨"166", "Milk Mar…", false, []⟩,
  ⟨"167", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Slaughte…", false, ["Am. - 19…", "Reg. 8 s…", "Reg. 11 …", "Schs. 4,…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Headage …", true, ["- spent"]⟩,
  ⟨"171", "Ulster S…", false, []⟩,
  ⟨"172", "Exported…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Solicito…", true, ["- spent"]⟩,
  ⟨"175", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Civil Au…", true, ["- spent"]⟩,
  ⟨"177", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"178", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"179", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"18", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Fire Ser…", false, ["Appl. wi…", "Sch. am.…"]⟩,
  ⟨"182", "Fire Ser…", false, ["Sch. am.…"]⟩,
  ⟨"183", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"184", "General …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent] := by decide +kernel
