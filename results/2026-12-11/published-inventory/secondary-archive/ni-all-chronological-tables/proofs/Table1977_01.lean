import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"145", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"146", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"15", "Educatio…", true, ["- spent"]⟩,
  ⟨"150", "Employme…", false, []⟩,
  ⟨"151", "Resettle…", false, []⟩,
  ⟨"152", "Alkali, …", true, ["- rev. 198…"]⟩,
  ⟨"153", "Land Reg…", false, []⟩,
  ⟨"154", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Land Reg…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Land Reg…", false, []⟩,
  ⟨"157", "Industri…", false, []⟩,
  ⟨"158", "Industri…", false, []⟩,
  ⟨"159", "Industri…", false, []⟩,
  ⟨"16", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"160", "Industri…", false, []⟩,
  ⟨"161", "Industri…", false, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 4 a…", "Sch. 4 r…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "European…", true, ["- rev. 199…"]⟩,
  ⟨"166", "Social S…", false, ["Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"167", "Pensions…", false, ["- rev. wit…"]⟩,
  ⟨"168", "Police (…", false, []⟩,
  ⟨"169", "College …", true, ["- rev. 197…"]⟩,
  ⟨"17", "Cinemato…", false, []⟩,
  ⟨"170", "Medicine…", false, []⟩,
  ⟨"171", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"172", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"173", "Magistra…", false, []⟩,
  ⟨"174", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Oil Heat…", false, []⟩,
  ⟨"176", "Waiting …", true, ["- rev. 197…"]⟩,
  ⟨"177", "Labour R…", false, ["Art 4. r…", "Sch. am.…"]⟩,
  ⟨"178", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Medicine…", false, []⟩,
  ⟨"18", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"180", "Roads (T…", true, ["- rev. 198…"]⟩,
  ⟨"181", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"182", "Fruit Ju…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Local", true, []⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"187", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"188", "Salaries…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["145", "146", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "163", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "18", "180", "181", "182", "186", "187", "188"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
