import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"210", "Animal B…", false, []⟩,
  ⟨"211", "Superann…", false, []⟩,
  ⟨"212", "Legal Ad…", false, []⟩,
  ⟨"213", "General …", true, ["- rev. 200…"]⟩,
  ⟨"214", "Employme…", false, []⟩,
  ⟨"215", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"216", "Stakehol…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Meat (Ha…", true, ["- rev. 201…"]⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"22", "Adoption…", false, []⟩,
  ⟨"220", "Road Rac…", true, []⟩,
  ⟨"221", "Health a…", false, []⟩,
  ⟨"222", "Social S…", false, ["Regs. 1,…", "Reg. 3 r…", "Regs. 4,…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"223", "Insolven…", false, []⟩,
  ⟨"224", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"225", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"226", "Food and…", true, ["- rev. 200…"]⟩,
  ⟨"227", "Cycle Tr…", false, []⟩,
  ⟨"228", "Ground R…", false, []⟩,
  ⟨"229", "Land Reg…", false, []⟩,
  ⟨"23", "Police E…", false, []⟩,
  ⟨"230", "Allowanc…", false, []⟩,
  ⟨"231", "Change o…", false, []⟩,
  ⟨"232", "Road Rac…", true, []⟩,
  ⟨"233", "Cycle Tr…", false, []⟩,
  ⟨"234", "Roads (S…", false, []⟩,
  ⟨"235", "Cycle Tr…", false, []⟩,
  ⟨"236", "Jobseeke…", false, []⟩,
  ⟨"237", "Social S…", false, []⟩,
  ⟨"238", "Animal B…", false, []⟩,
  ⟨"239", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"24", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"240", "County C…", false, []⟩,
  ⟨"241", "Educatio…", false, ["Reg. 2 r…"]⟩,
  ⟨"242", "Births, …", true, ["- rev. 200…"]⟩,
  ⟨"243", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"244", "Fair Emp…", false, []⟩,
  ⟨"245", "Industri…", false, []⟩,
  ⟨"246", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"247", "Child Su…", false, []⟩,
  ⟨"248", "Controll…", true, ["- rev. 201…"]⟩,
  ⟨"249", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Welfare …", false, ["Reg. 2 r…"]⟩,
  ⟨"250", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Grounds …", false, []⟩,
  ⟨"252", "Property…", false, []⟩,
  ⟨"253", "Trustee …", false, []⟩
]
private def catalogueNumbers : List String := ["210", "211", "212", "213", "214", "216", "217", "219", "22", "221", "222", "223", "224", "225", "226", "228", "229", "23", "230", "231", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
