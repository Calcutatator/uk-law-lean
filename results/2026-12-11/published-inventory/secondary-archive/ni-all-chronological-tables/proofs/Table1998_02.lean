import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"209", "Apple an…", false, []⟩,
  ⟨"21", "County C…", false, []⟩,
  ⟨"210", "Welfare …", false, []⟩,
  ⟨"211", "Road Rac…", true, []⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Road Rac…", true, []⟩,
  ⟨"214", "Road Rac…", true, []⟩,
  ⟨"215", "Road Rac…", true, []⟩,
  ⟨"216", "Hastings…", false, []⟩,
  ⟨"217", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"218", "Prescrip…", false, []⟩,
  ⟨"219", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"22", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"220", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"221", "Larne Ha…", false, ["Art. 6 a…"]⟩,
  ⟨"222", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"223", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"224", "Road Rac…", true, []⟩,
  ⟨"225", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"227", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"228", "Local Go…", false, []⟩,
  ⟨"229", "Occupati…", false, []⟩,
  ⟨"23", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"230", "Disabili…", false, []⟩,
  ⟨"231", "Sex Disc…", false, []⟩,
  ⟨"232", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"233", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"234", "Royal Gr…", false, []⟩,
  ⟨"235", "Police (…", false, []⟩,
  ⟨"236", "Urban Cl…", false, ["Art. 2 a…", "Sch. rev…"]⟩,
  ⟨"237", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"238", "Environm…", false, []⟩,
  ⟨"239", "Child Be…", false, []⟩,
  ⟨"24", "Bread an…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 9 r…", "Reg. 11 …", "Sch. 3 r…"]⟩,
  ⟨"240", "Royal Ul…", false, []⟩,
  ⟨"241", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"242", "Suspensi…", false, []⟩,
  ⟨"243", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"244", "Roads (S…", false, []⟩,
  ⟨"245", "General …", false, []⟩,
  ⟨"246", "Road Rac…", true, []⟩,
  ⟨"247", "Road Rac…", true, []⟩,
  ⟨"248", "One-Way …", false, []⟩,
  ⟨"249", "Old Rect…", false, []⟩,
  ⟨"25", "Carrickf…", false, []⟩,
  ⟨"250", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"251", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"252", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"253", "Food Lab…", false, ["- rev. w/e…", "Regs. re…"]⟩,
  ⟨"254", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Schools …", false, []⟩,
  ⟨"256", "Schools …", false, []⟩,
  ⟨"257", "Industri…", false, []⟩,
  ⟨"258", "On-Stree…", false, []⟩,
  ⟨"259", "Control …", false, ["Sch. am.…"]⟩,
  ⟨"26", "Cadogan …", false, []⟩,
  ⟨"260", "Criminal…", false, []⟩,
  ⟨"261", "Children…", false, ["Sch. 1 a…"]⟩,
  ⟨"262", "Educatio…", false, ["Reg. 2 a…"]⟩
]
private def catalogueNumbers : List String := ["209", "21", "210", "217", "22", "221", "222", "223", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "237", "238", "239", "24", "240", "241", "242", "243", "245", "25", "250", "251", "252", "253", "255", "256", "257", "260", "261", "262"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
