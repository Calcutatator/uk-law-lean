import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"145", "Motor Ve…", false, []⟩,
  ⟨"146", "Social S…", false, []⟩,
  ⟨"147", "Teachers…", true, ["- rev. 200…"]⟩,
  ⟨"148", "Desertma…", false, []⟩,
  ⟨"149", "M1/M2 Li…", false, ["Art. 1 a…", "Art. 6 a…", "Sch. am.…"]⟩,
  ⟨"15", "Gaming (…", false, []⟩,
  ⟨"150", "Guarante…", false, []⟩,
  ⟨"151", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"152", "Dangerou…", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 a…", "Sch. 3 a…", "Sch. 5 a…", "Sch. 7 a…", "Sch. 8 a…"]⟩,
  ⟨"153", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"154", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"155", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"156", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"158", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"159", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"16", "Intercou…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 19 …", "Reg. 23 …", "Reg. 25 …", "Reg. 29 …", "Reg. 30 …"]⟩,
  ⟨"160", "Fish Lab…", true, ["- rev. 201…"]⟩,
  ⟨"161", "Social S…", false, []⟩,
  ⟨"162", "Less Fav…", false, []⟩,
  ⟨"163", "Departme…", false, []⟩,
  ⟨"164", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Marketin…", false, []⟩,
  ⟨"166", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"167", "Genetica…", false, ["Reg. 2 a…", "Reg. 9 r…", "Reg. 11 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 17A…", "Reg. 20 …", "Reg. 21 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 31 …", "Reg. 32 …", "Reg. 34 …", "Reg. 35 …", "Reg. 37 …", "Sch. 1 a…", "Sch. 1A …", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"168", "Social S…", false, []⟩,
  ⟨"169", "Pension …", false, []⟩,
  ⟨"17", "Magistra…", false, ["Rule 2 a…", "Rule 4 a…", "Rule 7 a…", "Rule 7A …", "Rule 8 a…", "Rule 10 …", "Rule 11 …", "Sch. am.…"]⟩,
  ⟨"170", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"171", "Housing …", false, []⟩,
  ⟨"172", "Housing …", false, []⟩,
  ⟨"173", "Flexible…", false, ["Reg. 15 …", "Reg. 15A…"]⟩,
  ⟨"174", "Flexible…", false, ["- rev. wit…"]⟩,
  ⟨"175", "Plant He…", false, []⟩,
  ⟨"176", "Optical …", false, ["Regs. 8,…", "Reg. 10 …"]⟩,
  ⟨"177", "Road Rac…", true, []⟩,
  ⟨"178", "Road Rac…", true, []⟩,
  ⟨"179", "Road Rac…", true, []⟩,
  ⟨"18", "Social S…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 6B …", "Reg. 10 …", "Reg. 11 …", "Regs. 19…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Road Rac…", true, []⟩,
  ⟨"182", "Natural …", true, ["- rev. 200…"]⟩,
  ⟨"183", "Motor Ve…", false, []⟩,
  ⟨"184", "Police S…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Valuatio…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["145", "146", "147", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "18", "182", "183", "184", "185", "186"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
