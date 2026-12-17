import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"144", "Social S…", false, ["Am. - 19…", "Mod. - 2…"]⟩,
  ⟨"145", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Judgment…", false, ["Am. -198…", "Rule 2 a…", "Rule 7 a…", "Rule 27 …", "Rule 28 …", "Rule 39 …", "Rule 57 …", "Rule 80 …", "Sch. 1 a…", "Pt. 2 an…", "Sch. 3 s…"]⟩,
  ⟨"148", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"149", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Electora…", false, []⟩,
  ⟨"150", "Gas (Met…", false, []⟩,
  ⟨"151", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"152", "Mineral …", true, ["- rev. 198…"]⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Industri…", false, []⟩,
  ⟨"156", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"157", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"158", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"159", "Welfare …", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 5 s…", "Regs. 9 …", "Reg. 22 …", "Schs. 1,…", "Sch. 4 i…"]⟩,
  ⟨"16", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"160", "Not prin…", true, []⟩,
  ⟨"161", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"162", "Prohibit…", false, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Rules of…", false, []⟩,
  ⟨"167", "Not prin…", true, []⟩,
  ⟨"168", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"169", "Foyle Ar…", false, ["Am. - 19…", "Reg. 2 a…", "Regs. 4,…", "Regs. 9,…", "Reg. 9 s…", "Reg. 10 …", "Reg. 18 …", "Reg. 13A…", "Reg. 14 …", "Reg. 14A…", "Reg. 17 …"]⟩,
  ⟨"17", "Fertilis…", false, []⟩,
  ⟨"170", "Ulster S…", false, []⟩,
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"174", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"175", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"176", "Industri…", false, []⟩,
  ⟨"177", "Industri…", false, []⟩,
  ⟨"178", "Police C…", false, []⟩,
  ⟨"179", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"18", "Milk Aid…", true, ["- spent"]⟩,
  ⟨"180", "Not prin…", true, []⟩,
  ⟨"181", "Not prin…", true, []⟩,
  ⟨"182", "Medicine…", false, []⟩,
  ⟨"183", "Agricult…", false, []⟩,
  ⟨"184", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"185", "Divorce …", true, ["- rev. 199…"]⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"188", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"19", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"190", "Road Hau…", true, ["- rev. Roa…"]⟩,
  ⟨"191", "Antioxid…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["144", "145", "147", "148", "149", "15", "150", "151", "152", "155", "156", "157", "158", "159", "16", "161", "162", "166", "168", "169", "17", "170", "173", "174", "175", "176", "177", "178", "179", "18", "182", "183", "184", "185", "187", "188", "189", "19", "190", "191"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
