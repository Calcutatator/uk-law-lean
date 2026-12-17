import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"138", "Route B3…", false, []⟩,
  ⟨"139", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"140", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"141", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"142", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"143", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"144", "Internat…", false, []⟩,
  ⟨"145", "Passenge…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Regs. 3A…", "Reg. 3B …", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 6A…", "Reg. 6A …", "Reg. 6B …", "Reg. 6C …", "Reg. 6D …", "Reg. 6E …", "Reg. 6F …", "Reg. 7 s…", "Reg. 7 a…", "Regs. 7A…", "Reg. 7A …", "Reg. 7B …", "Reg. 7E …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 s…", "Reg. 10 …", "Regs. 10…", "Reg. 10A…", "Reg. 10C…", "Reg. 40 …", "Sch. 1 r…", "Schs. 2,…"]⟩,
  ⟨"146", "Motor Ve…", false, []⟩,
  ⟨"147", "Repairs …", false, []⟩,
  ⟨"148", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Children…", false, []⟩,
  ⟨"150", "Social S…", false, ["Art. 2 a…", "Sch. rev…"]⟩,
  ⟨"151", "Social S…", false, ["Art. 2 a…", "Sch. rev…"]⟩,
  ⟨"152", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"153", "Children…", false, ["Sch. rev…"]⟩,
  ⟨"154", "Road Rac…", true, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Land Reg…", true, ["- rev. 200…"]⟩,
  ⟨"158", "Road Rac…", true, []⟩,
  ⟨"159", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"16", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"160", "Health a…", false, []⟩,
  ⟨"161", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"162", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"163", "One-Way …", false, []⟩,
  ⟨"164", "Plastic …", true, ["- rev. 199…"]⟩,
  ⟨"165", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"166", "Lancaste…", false, []⟩,
  ⟨"167", "Medicine…", false, []⟩,
  ⟨"168", "Social S…", false, []⟩,
  ⟨"169", "Temporar…", true, []⟩,
  ⟨"17", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"170", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"171", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"172", "Communit…", false, []⟩,
  ⟨"173", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"174", "Old Dund…", false, []⟩,
  ⟨"175", "Beef (Em…", true, ["- rev. 199…"]⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Weights …", false, []⟩,
  ⟨"178", "Temporar…", true, ["- rev. 199…"]⟩,
  ⟨"179", "Companie…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Regs. 9,…", "Reg. 10A…", "Reg. 11 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3A …"]⟩,
  ⟨"18", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"180", "Jobseeke…", false, []⟩,
  ⟨"181", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "156", "157", "159", "16", "160", "161", "162", "163", "164", "165", "168", "17", "170", "171", "172", "173", "175", "177", "178", "179", "18", "180", "181"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
