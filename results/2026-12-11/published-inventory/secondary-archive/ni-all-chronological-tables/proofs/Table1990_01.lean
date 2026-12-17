import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"137", "Income R…", false, ["Reg. 2 r…"]⟩,
  ⟨"138", "Family C…", false, ["Regs. 3,…", "Reg. 12 …"]⟩,
  ⟨"139", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Former R…", false, []⟩,
  ⟨"140", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"142", "Medicine…", false, []⟩,
  ⟨"143", "Medicine…", false, []⟩,
  ⟨"144", "Census O…", false, []⟩,
  ⟨"145", "Air Qual…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"146", "Road Rac…", true, []⟩,
  ⟨"147", "Noise at…", true, ["- rev. 200…"]⟩,
  ⟨"148", "Former R…", false, []⟩,
  ⟨"149", "Mountcoo…", false, []⟩,
  ⟨"15", "Former R…", false, []⟩,
  ⟨"150", "Kiln Roa…", false, []⟩,
  ⟨"151", "Meat and…", false, ["- rev. wit…"]⟩,
  ⟨"152", "Fixed Pe…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Road Tra…", false, []⟩,
  ⟨"154", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"156", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"157", "General …", true, ["- rev. 199…"]⟩,
  ⟨"158", "Pharmace…", true, ["- rev. 199…"]⟩,
  ⟨"159", "Road Rac…", true, []⟩,
  ⟨"16", "Irish St…", false, []⟩,
  ⟨"160", "Preferen…", false, []⟩,
  ⟨"161", "Mental H…", false, []⟩,
  ⟨"162", "One-Way …", true, ["- rev. 199…"]⟩,
  ⟨"163", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"164", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"166", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"167", "Ashgrove…", false, []⟩,
  ⟨"168", "Marcus W…", false, []⟩,
  ⟨"169", "Scotch W…", false, []⟩,
  ⟨"17", "Divis Co…", false, []⟩,
  ⟨"170", "Scotch W…", false, []⟩,
  ⟨"171", "Control …", false, []⟩,
  ⟨"172", "Self-Pro…", true, ["- rev. SI …"]⟩,
  ⟨"173", "Roads (T…", true, []⟩,
  ⟨"174", "Employme…", false, []⟩,
  ⟨"175", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"176", "Companie…", false, []⟩,
  ⟨"177", "Insolven…", false, []⟩,
  ⟨"178", "Roads (T…", true, []⟩,
  ⟨"179", "Roads (T…", true, []⟩,
  ⟨"18", "Rose Bro…", false, []⟩,
  ⟨"180", "Horse Ra…", false, []⟩,
  ⟨"181", "Harbour …", true, ["- rev. 200…"]⟩,
  ⟨"182", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"183", "Roads (T…", true, []⟩,
  ⟨"184", "Roads (T…", true, []⟩,
  ⟨"185", "Roads (T…", true, []⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Former R…", false, []⟩,
  ⟨"189", "St. Mary…", false, []⟩,
  ⟨"19", "Moyard C…", false, []⟩,
  ⟨"190", "Motor Ve…", false, ["Art. 3 a…", "Art. 4 a…", "Art. 4 r…", "Art. 7 a…"]⟩,
  ⟨"191", "General …", false, []⟩,
  ⟨"192", "One-Way …", false, []⟩,
  ⟨"193", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Preserve…", false, ["Reg. 2 a…", "Regs. 2A…", "Sch. 7 a…"]⟩,
  ⟨"195", "Home Pur…", false, []⟩,
  ⟨"196", "Petty Se…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["137", "138", "139", "140", "144", "145", "147", "151", "152", "153", "154", "155", "156", "157", "158", "160", "161", "162", "163", "164", "165", "166", "169", "170", "171", "172", "174", "175", "176", "177", "180", "181", "182", "190", "191", "192", "193", "194", "195", "196"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
