import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"15", "Road Rac…", true, []⟩,
  ⟨"150", "Employme…", false, []⟩,
  ⟨"151", "Non-IACS…", false, []⟩,
  ⟨"152", "Houses i…", false, []⟩,
  ⟨"153", "Non-Dome…", true, ["- rev. 200…"]⟩,
  ⟨"154", "Medicate…", false, []⟩,
  ⟨"155", "Feedings…", false, []⟩,
  ⟨"156", "General …", false, ["Reg. 32 …", "Reg. 85 …", "Reg. 88 …", "Sch. 1 r…"]⟩,
  ⟨"157", "Industri…", false, []⟩,
  ⟨"158", "Fair Emp…", false, []⟩,
  ⟨"159", "Douglas …", false, []⟩,
  ⟨"16", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"160", "Farm Gro…", false, []⟩,
  ⟨"161", "Welfare …", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"162", "Travelli…", false, ["Reg. 3 r…"]⟩,
  ⟨"163", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"164", "Fair Emp…", false, ["- rev. wit…"]⟩,
  ⟨"165", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"166", "Jobseeke…", false, []⟩,
  ⟨"167", "Legal Ai…", false, []⟩,
  ⟨"168", "Legal Ad…", false, []⟩,
  ⟨"169", "Legal Ad…", false, []⟩,
  ⟨"17", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"170", "Road Rac…", true, []⟩,
  ⟨"171", "Equal Pa…", false, []⟩,
  ⟨"172", "Sex Disc…", false, []⟩,
  ⟨"173", "Sea Fish…", true, ["- rev. 200…"]⟩,
  ⟨"174", "Route U4…", false, []⟩,
  ⟨"175", "Craigadi…", false, []⟩,
  ⟨"176", "Crosshil…", false, []⟩,
  ⟨"177", "Dunnabra…", false, []⟩,
  ⟨"178", "Iveagh C…", false, []⟩,
  ⟨"179", "Motor Ca…", false, ["Regs. 1 …", "Regs. 3 …", "Regs. 16…", "Regs. 23…", "Sch. 1 r…", "Schs. 2 …"]⟩,
  ⟨"18", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"180", "Legal Ad…", false, []⟩,
  ⟨"181", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"182", "Food (Je…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Potatoes…", true, ["- rev. 202…"]⟩,
  ⟨"184", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Occupati…", false, []⟩,
  ⟨"188", "Optical …", false, []⟩,
  ⟨"189", "Weighing…", false, []⟩,
  ⟨"19", "Taxis (N…", false, ["Reg. 2 a…"]⟩,
  ⟨"190", "Companie…", false, []⟩,
  ⟨"191", "Non-Dome…", true, ["- rev. 201…"]⟩,
  ⟨"192", "Rent Boo…", false, []⟩,
  ⟨"193", "Access r…", false, []⟩,
  ⟨"194", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Medicine…", false, []⟩,
  ⟨"196", "Reportin…", false, []⟩,
  ⟨"197", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"198", "Allocati…", true, ["- rev. 200…"]⟩,
  ⟨"199", "Homeless…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["150", "151", "152", "153", "154", "155", "156", "157", "158", "16", "161", "162", "163", "164", "165", "166", "167", "168", "169", "171", "172", "173", "179", "18", "180", "181", "182", "183", "187", "188", "189", "19", "190", "191", "192", "194", "196", "197", "198", "199"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
