import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"14", "Level Cr…", false, []⟩,
  ⟨"140", "Colleges…", false, []⟩,
  ⟨"141", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"142", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"143", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"144", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"145", "Licence …", false, []⟩,
  ⟨"146", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"147", "Income S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 11 …"]⟩,
  ⟨"148", "Family C…", false, []⟩,
  ⟨"149", "Categori…", false, ["Reg. 2 a…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 5 r…", "Schs. 6 …"]⟩,
  ⟨"15", "Gas Cyli…", true, ["- rev. 200…"]⟩,
  ⟨"150", "Tourist …", true, ["- rev. 201…"]⟩,
  ⟨"151", "Social S…", false, ["Mod. - 1…"]⟩,
  ⟨"152", "Control …", false, []⟩,
  ⟨"153", "One-Way …", false, []⟩,
  ⟨"154", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"155", "Optical …", false, ["Rev. (ex…"]⟩,
  ⟨"156", "Dental C…", true, ["- rev. 199…"]⟩,
  ⟨"157", "State Sc…", false, []⟩,
  ⟨"158", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"159", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"16", "Statutor…", false, []⟩,
  ⟨"160", "Route B6…", false, []⟩,
  ⟨"161", "Route A1…", false, []⟩,
  ⟨"162", "Medicine…", false, ["Regs. 6,…", "Sch. 1 a…", "Sch. 2B …"]⟩,
  ⟨"163", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"164", "Medicine…", false, []⟩,
  ⟨"165", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"166", "Tin in F…", true, ["- rev. 200…"]⟩,
  ⟨"167", "Food Pre…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Cinema L…", false, []⟩,
  ⟨"169", "Educatio…", false, ["Art. 5 r…", "Art. 6 r…", "Art. 7 r…"]⟩,
  ⟨"17", "Statutor…", false, ["Reg. 2 a…"]⟩,
  ⟨"170", "Road Rac…", true, []⟩,
  ⟨"171", "Grammar …", false, ["Reg. 6 a…", "Reg. 6 s…"]⟩,
  ⟨"172", "Food (Co…", true, ["- rev. 200…"]⟩,
  ⟨"173", "Road Rac…", true, []⟩,
  ⟨"174", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"175", "One-Way …", false, []⟩,
  ⟨"176", "Roads (C…", false, []⟩,
  ⟨"177", "Electric…", true, ["- rev. 200…"]⟩,
  ⟨"178", "Electric…", false, ["Reg. 2 a…"]⟩,
  ⟨"179", "Electric…", false, []⟩,
  ⟨"18", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"180", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"181", "Food Pro…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Homes In…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "166", "167", "168", "169", "17", "171", "172", "174", "175", "176", "177", "178", "179", "18", "180", "181", "183"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
