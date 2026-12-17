import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"223", "Regulati…", false, []⟩,
  ⟨"224", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"225", "Employme…", false, []⟩,
  ⟨"226", "Communit…", false, []⟩,
  ⟨"227", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"228", "Prohibit…", false, []⟩,
  ⟨"229", "Little C…", false, []⟩,
  ⟨"23", "Environm…", true, ["- rev. 201…"]⟩,
  ⟨"230", "Road Rac…", true, []⟩,
  ⟨"231", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"232", "Roads (S…", false, ["Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"233", "Off-Stre…", false, []⟩,
  ⟨"234", "Day Care…", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 21 …", "Reg. 31 …", "Sch. 2 a…"]⟩,
  ⟨"235", "Domicili…", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 18 …", "Reg. 28 …", "Sch. 2 a…"]⟩,
  ⟨"236", "Resident…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 13 …", "Reg. 18 …", "Reg. 32 …"]⟩,
  ⟨"237", "Justice …", false, []⟩,
  ⟨"238", "Motor Ve…", false, []⟩,
  ⟨"239", "Road Veh…", false, []⟩,
  ⟨"24", "Recovery…", false, []⟩,
  ⟨"240", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"241", "On-Stree…", false, []⟩,
  ⟨"242", "Motorway…", true, ["- rev 2008…"]⟩,
  ⟨"243", "River La…", false, []⟩,
  ⟨"244", "Rate Rel…", false, []⟩,
  ⟨"245", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"246", "Bee Dise…", false, ["Art. 11 …", "Art. 12 …"]⟩,
  ⟨"247", "Art. 15 …", false, ["Offshore…", "Regs. am…", "Reg. 2 a…", "Reg. 4 a…", "Regs. 6,…", "Reg. 14 …", "Reg. 27 …", "Sch. 1 r…", "Sch. 2 a…", "Sch. 10 …"]⟩,
  ⟨"248", "Disabili…", false, []⟩,
  ⟨"249", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"25", "Special …", false, []⟩,
  ⟨"250", "One-Way …", false, ["Sch. 1 a…"]⟩,
  ⟨"251", "Plant Pr…", false, ["Reg. 3 r…"]⟩,
  ⟨"252", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"253", "Roads (S…", true, ["- rev. 201…"]⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "Lands Tr…", true, ["- rev 2008…"]⟩,
  ⟨"256", "Roads (C…", false, ["Sch. 2 a…"]⟩,
  ⟨"257", "Road Rac…", true, []⟩,
  ⟨"258", "Landfill…", false, []⟩,
  ⟨"259", "Salaries…", false, []⟩,
  ⟨"26", "Pensions…", false, []⟩,
  ⟨"260", "Whole of…", false, []⟩,
  ⟨"261", "Equality…", false, []⟩,
  ⟨"262", "Jobseeke…", false, []⟩,
  ⟨"263", "Social S…", false, []⟩,
  ⟨"264", "Travelli…", false, []⟩,
  ⟨"265", "Air Qual…", true, ["- rev. 201…"]⟩,
  ⟨"266", "Housing …", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"267", "Trunk Ro…", false, []⟩,
  ⟨"268", "Road Rac…", true, []⟩,
  ⟨"269", "Health a…", false, []⟩,
  ⟨"27", "Less Fav…", false, ["Regs. 5,…", "Regs. 14…", "Reg. 24 …"]⟩,
  ⟨"270", "Loading …", false, ["Art. 4 a…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"271", "Pig Carc…", true, ["- rev. 201…"]⟩,
  ⟨"272", "Sulphur …", false, ["Reg. 2 s…", "Reg. 2 a…", "Reg. 4 s…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 s…", "Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"273", "Phosphor…", true, ["- rev. 201…"]⟩,
  ⟨"274", "Foyle Ar…", false, []⟩
]
private def catalogueNumbers : List String := ["223", "224", "225", "226", "23", "234", "235", "236", "237", "238", "239", "24", "240", "242", "243", "244", "245", "246", "247", "248", "25", "251", "252", "255", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "269", "27", "271", "272", "273", "274"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
