import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"135", "Cycle Ro…", false, []⟩,
  ⟨"136", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"137", "Forestry…", false, []⟩,
  ⟨"138", "Forestry…", false, []⟩,
  ⟨"139", "Forestry…", false, []⟩,
  ⟨"14", "Parking …", false, ["Art. 1 a…", "Art. 2 -…", "Art. 5 r…", "Art. 5 a…", "Art. 6 r…", "Art. 6 a…", "Art. 7 -…", "Art. 12 …", "Art. 13 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 2 a…"]⟩,
  ⟨"140", "County C…", false, []⟩,
  ⟨"141", "Health a…", false, []⟩,
  ⟨"142", "Statisti…", false, []⟩,
  ⟨"143", "Statisti…", false, []⟩,
  ⟨"144", "Agricult…", false, []⟩,
  ⟨"145", "Charitie…", false, []⟩,
  ⟨"146", "Charitie…", false, ["Art. 2 r…"]⟩,
  ⟨"147", "Council …", false, []⟩,
  ⟨"148", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"149", "Attorney…", false, []⟩,
  ⟨"15", "Rates (T…", true, ["- rev. 201…"]⟩,
  ⟨"150", "Attorney…", false, []⟩,
  ⟨"151", "Quality …", false, []⟩,
  ⟨"152", "Off-Stre…", false, []⟩,
  ⟨"153", "Nugent's…", false, []⟩,
  ⟨"154", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"155", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"156", "Bruceval…", false, []⟩,
  ⟨"157", "Knocksal…", false, []⟩,
  ⟨"158", "Glenvarn…", false, []⟩,
  ⟨"159", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"16", "Rates (R…", false, []⟩,
  ⟨"160", "Pollutio…", false, ["Regs. mo…", "Reg. 2 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 19 …", "Reg. 26 …", "Reg. 32 …", "Reg. 36 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 7 a…", "Schs. 9A…", "Sch. 9A …", "Sch. 11 …", "Sch. 12 …", "Sch. 13A…"]⟩,
  ⟨"161", "Landfill…", false, ["Reg. 4 r…"]⟩,
  ⟨"162", "Criminal…", false, []⟩,
  ⟨"163", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"164", "Emergenc…", false, []⟩,
  ⟨"165", "Compulso…", false, []⟩,
  ⟨"166", "Industri…", false, []⟩,
  ⟨"167", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "Road Rac…", true, []⟩,
  ⟨"17", "Rates (E…", true, ["- rev. 201…"]⟩,
  ⟨"170", "Motor Ve…", false, []⟩
]
private def catalogueNumbers : List String := ["135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
