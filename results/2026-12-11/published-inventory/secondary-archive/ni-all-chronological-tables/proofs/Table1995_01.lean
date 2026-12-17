import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"142", "Eastern …", false, []⟩,
  ⟨"143", "Northern…", false, ["Art. 3 a…"]⟩,
  ⟨"144", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"145", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"146", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"147", "Experime…", false, []⟩,
  ⟨"148", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"149", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"15", "Apple Or…", false, ["- rev. wit…"]⟩,
  ⟨"150", "Social S…", false, ["Reg. 5 r…", "Reg. 6 r…", "Reg. 9 r…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Regs. 14…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …"]⟩,
  ⟨"151", "County C…", false, ["Rule 2 r…", "Sch. 4 F…", "Sch. 5 r…"]⟩,
  ⟨"152", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"154", "Motor Ca…", true, ["- rev. 200…"]⟩,
  ⟨"155", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"156", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"157", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"158", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"159", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"16", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"160", "Road Rac…", true, []⟩,
  ⟨"161", "Road Rac…", true, []⟩,
  ⟨"162", "Child Su…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"163", "Bann Str…", false, []⟩,
  ⟨"164", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Temporar…", true, []⟩,
  ⟨"166", "Temporar…", true, []⟩,
  ⟨"167", "Personal…", false, ["Rules 1,…", "Rule 2 r…", "Rule 15A…"]⟩,
  ⟨"168", "Racing P…", true, ["- rev. 199…"]⟩,
  ⟨"169", "Social S…", false, []⟩,
  ⟨"17", "Litter (…", true, ["- rev. 201…"]⟩,
  ⟨"170", "Temporar…", true, []⟩,
  ⟨"171", "Newtowna…", false, []⟩,
  ⟨"172", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"173", "Welfare …", false, []⟩,
  ⟨"174", "Fish Hea…", true, ["- rev. 199…"]⟩,
  ⟨"175", "Neill's …", false, []⟩,
  ⟨"176", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"177", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"178", "Main Str…", false, []⟩,
  ⟨"179", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"18", "Litter (…", false, []⟩,
  ⟨"180", "Back Str…", false, []⟩,
  ⟨"181", "Route U6…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"184", "Litter (…", false, []⟩,
  ⟨"185", "Belfast …", false, []⟩,
  ⟨"186", "Medicine…", false, []⟩,
  ⟨"187", "Farm and…", false, []⟩,
  ⟨"188", "Judicial…", false, []⟩,
  ⟨"189", "Judicial…", false, ["Pts. 3. …", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2.2…", "Reg. 2.3…", "Reg. 2.6…", "Reg. 2.1…", "Reg. 3.1…", "Reg. 4 a…", "Reg. 4.3…", "Reg. 4.6…", "Reg. 4.7…"]⟩,
  ⟨"19", "Child Su…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 r…"]⟩
]
private def catalogueNumbers : List String := ["142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "162", "164", "167", "168", "169", "17", "172", "173", "174", "176", "177", "179", "18", "183", "184", "185", "187", "188", "189", "19"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
