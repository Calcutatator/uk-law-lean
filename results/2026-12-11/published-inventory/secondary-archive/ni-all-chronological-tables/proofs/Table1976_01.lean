import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"139", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Heating,…", false, []⟩,
  ⟨"140", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Amendmen…", true, []⟩,
  ⟨"143", "Water (T…", false, ["- rev. 197…"]⟩,
  ⟨"144", "Zoonoses…", true, ["- rev. 199…"]⟩,
  ⟨"145", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Lands Tr…", false, ["Am. - 19…", "Forms AC…", "Rule 2 a…", "Rule 5 a…", "Rules A1…", "Rule A11…", "Pt. VII …", "Sch. 1 f…", "Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Family A…", false, []⟩,
  ⟨"149", "Fishing …", false, ["- rev. wit…"]⟩,
  ⟨"15", "Cream (A…", false, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "Social S…", true, []⟩,
  ⟨"152", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"153", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"156", "Insuranc…", false, ["- rev. wit…"]⟩,
  ⟨"157", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Industri…", false, []⟩,
  ⟨"162", "Industri…", false, []⟩,
  ⟨"163", "Industri…", false, []⟩,
  ⟨"164", "Family I…", false, ["- rev. 197…"]⟩,
  ⟨"165", "Specifie…", false, ["- rev. 200…"]⟩,
  ⟨"166", "Colleges…", false, ["- rev. 199…"]⟩,
  ⟨"167", "Industri…", false, []⟩,
  ⟨"168", "Industri…", false, []⟩,
  ⟨"169", "Industri…", false, []⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"171", "Pharmace…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Polling …", false, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Social S…", false, ["Am. - 19…", "Appl. wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Sch. 1 a…", "Sch.1 su…", "Sch. 1 P…", "Sch. IA …", "Sch. IB …", "Schs. 1A…", "Sch. 2 s…", "Sch 2 am…", "Sch. 2 P…"]⟩,
  ⟨"176", "Housing …", false, []⟩,
  ⟨"177", "Meetings…", false, []⟩,
  ⟨"178", "Industri…", false, []⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Electric…", false, []⟩,
  ⟨"180", "81/2% Ul…", false, ["- rev. wit…", "81/2% Ul…"]⟩,
  ⟨"182", "Roads (S…", false, ["Am. - 19…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"183", "Cocoa an…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Livestoc…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["139", "14", "140", "141", "142", "144", "145", "146", "148", "149", "15", "151", "152", "153", "154", "155", "156", "16", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "173", "175", "176", "177", "178", "18", "180", "181", "182", "183", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .unmatchedNumber, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
