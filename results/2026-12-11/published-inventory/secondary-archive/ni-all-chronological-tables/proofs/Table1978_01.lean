import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"15", "Judicial…", true, ["- rev. 198…"]⟩,
  ⟨"150", "Prohibit…", false, []⟩,
  ⟨"151", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"152", "Motor Cy…", true, ["- rev. 198…"]⟩,
  ⟨"153", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Employme…", false, []⟩,
  ⟨"156", "Prohibit…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Industri…", false, []⟩,
  ⟨"16", "Teachers…", false, []⟩,
  ⟨"160", "Industri…", false, []⟩,
  ⟨"161", "Industri…", false, []⟩,
  ⟨"162", "Industri…", false, []⟩,
  ⟨"163", "Industri…", false, []⟩,
  ⟨"164", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"165", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"166", "Aerated …", true, ["- spent"]⟩,
  ⟨"167", "Brush an…", true, ["- spent"]⟩,
  ⟨"168", "Pharmace…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"17", "Road Tra…", true, ["- spent"]⟩,
  ⟨"170", "Industri…", false, []⟩,
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Coroners…", false, []⟩,
  ⟨"178", "Small Dw…", false, ["Sch. 2 a…"]⟩,
  ⟨"179", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"18", "Communit…", true, ["- spent"]⟩,
  ⟨"180", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"181", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"182", "Milk and…", false, []⟩,
  ⟨"183", "Industri…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Risk of …", true, ["- rev. 199…"]⟩,
  ⟨"186", "Legal Ad…", false, []⟩,
  ⟨"187", "Legal Ad…", false, []⟩,
  ⟨"188", "Legal Ai…", false, []⟩,
  ⟨"189", "Milk Rec…", true, ["- rev. 198…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Coroners…", false, []⟩,
  ⟨"191", "Legal Ai…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["149", "15", "150", "151", "152", "153", "154", "155", "156", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "175", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
