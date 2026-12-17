import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Readymad…", false, ["- rev. 196…"]⟩,
  ⟨"142", "Readymad…", false, ["- rev. 197…"]⟩,
  ⟨"143", "Dressmak…", false, ["- rev. 196…"]⟩,
  ⟨"144", "Dressmak…", false, ["- rev. 196…"]⟩,
  ⟨"145", "Dressmak…", false, ["- rev. 196…"]⟩,
  ⟨"146", "Civil Au…", false, ["- spent"]⟩,
  ⟨"147", "Local", false, []⟩,
  ⟨"148", "Road Fre…", false, ["- rev. 196…"]⟩,
  ⟨"149", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"15", "College …", true, ["- rev. 196…"]⟩,
  ⟨"150", "Marketin…", false, ["Am.- 196…"]⟩,
  ⟨"151", "Abstract…", true, ["- rev. 199…"]⟩,
  ⟨"152", "National…", true, ["- spent"]⟩,
  ⟨"153", "Industri…", false, []⟩,
  ⟨"154", "Industri…", false, []⟩,
  ⟨"155", "Religiou…", true, ["- spent"]⟩,
  ⟨"156", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"158", "Emergenc…", true, ["- spent"]⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"160", "Roads (S…", false, ["Am.- 196…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 5 r…"]⟩,
  ⟨"161", "New Town…", false, ["Ext. - 1…"]⟩,
  ⟨"162", "Agricult…", true, ["- spent"]⟩,
  ⟨"163", "Agricult…", true, ["- spent"]⟩,
  ⟨"164", "Agricult…", true, ["- spent"]⟩,
  ⟨"165", "Agricult…", true, ["- spent"]⟩,
  ⟨"166", "Agricult…", true, ["- spent"]⟩,
  ⟨"167", "Fishery …", true, ["- rev. 197…"]⟩,
  ⟨"168", "Skimmed …", true, ["- rev. 196…"]⟩,
  ⟨"169", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"17", "Cheese R…", true, ["- rev. 197…"]⟩,
  ⟨"170", "National…", true, ["- spent"]⟩,
  ⟨"171", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Marketin…", true, ["- supersed…"]⟩,
  ⟨"173", "Civil Au…", true, ["- spent"]⟩,
  ⟨"174", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Game Pre…", true, ["- spent"]⟩,
  ⟨"176", "Fisherie…", true, ["- spent"]⟩,
  ⟨"177", "Institut…", true, ["- spent"]⟩,
  ⟨"178", "Belfast …", true, ["- spent"]⟩,
  ⟨"179", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Wild Bir…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["141", "142", "143", "144", "145", "146", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "176", "177", "178", "179", "180"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .spent] := by decide +kernel
