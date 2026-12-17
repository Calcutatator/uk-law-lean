import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"21", "Glenkyle…", false, []⟩,
  ⟨"210", "Divorce …", false, ["Reg. 3 a…", "Regs. 7,…"]⟩,
  ⟨"211", "Criminal…", false, []⟩,
  ⟨"212", "Legal Ai…", false, []⟩,
  ⟨"213", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"214", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"215", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"216", "Game Bir…", false, []⟩,
  ⟨"217", "General …", true, ["- rev. 200…"]⟩,
  ⟨"218", "Criminal…", false, []⟩,
  ⟨"219", "Part-tim…", false, ["Reg. 2 a…", "Reg. 8 r…", "Reg. 8 a…", "Reg. 8A …", "Regt. 13…", "Reg. 14 …"]⟩,
  ⟨"22", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"220", "Medicine…", false, []⟩,
  ⟨"221", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"222", "Income S…", false, []⟩,
  ⟨"223", "Road Rac…", true, []⟩,
  ⟨"224", "Anthrax …", false, []⟩,
  ⟨"225", "Anthrax …", false, []⟩,
  ⟨"226", "Criminal…", false, []⟩,
  ⟨"227", "Crown Co…", false, ["Reg. 1 r…", "Reg. 3 r…"]⟩,
  ⟨"228", "Fair Emp…", false, []⟩,
  ⟨"229", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"23", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"230", "Road Rac…", true, []⟩,
  ⟨"231", "Road Rac…", true, []⟩,
  ⟨"232", "Environm…", false, ["Regs. mo…", "Reg. 2 a…", "Reg. 11 …", "Sch. 1 a…"]⟩,
  ⟨"233", "Animal F…", false, []⟩,
  ⟨"234", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"235", "Infant F…", false, []⟩,
  ⟨"236", "One-Way …", false, []⟩,
  ⟨"237", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"238", "Road Rac…", true, []⟩,
  ⟨"239", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"24", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"240", "Industri…", false, []⟩,
  ⟨"241", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"242", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"243", "Rules of…", false, []⟩,
  ⟨"244", "Educatio…", false, ["Reg. 2 r…"]⟩,
  ⟨"245", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"246", "Social S…", false, []⟩,
  ⟨"247", "Insolven…", false, []⟩,
  ⟨"248", "Foyle Ar…", true, ["- rev. 201…"]⟩,
  ⟨"249", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"25", "One - Wa…", false, []⟩,
  ⟨"250", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"252", "On-Stree…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"254", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Jobseeke…", false, []⟩,
  ⟨"256", "Prescrip…", false, []⟩,
  ⟨"257", "Medicine…", false, []⟩,
  ⟨"258", "Medicine…", false, []⟩,
  ⟨"259", "Social F…", false, ["Reg. 1 r…", "Reg. 3 r…"]⟩,
  ⟨"26", "Route U1…", false, []⟩,
  ⟨"260", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Regs. 4,…", "Reg. 5 r…"]⟩
]
private def catalogueNumbers : List String := ["210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "221", "222", "224", "225", "226", "227", "228", "23", "232", "233", "234", "235", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "253", "254", "255", "259", "260"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
