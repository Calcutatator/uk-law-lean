import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"226", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"227", "Motor Ve…", false, []⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Greenvil…", false, []⟩,
  ⟨"230", "Steen's …", false, []⟩,
  ⟨"231", "Syringa …", false, []⟩,
  ⟨"232", "General …", true, ["- rev. 199…"]⟩,
  ⟨"233", "Curricul…", false, ["Rev. in …", "Art. 10 …"]⟩,
  ⟨"234", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"235", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"236", "Income S…", false, []⟩,
  ⟨"237", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"238", "Burial G…", false, ["Sch. 2 a…"]⟩,
  ⟨"239", "Trade Un…", false, ["Art. 2 a…", "Art. 3 a…"]⟩,
  ⟨"24", "Coolbeg …", false, []⟩,
  ⟨"240", "Funds fo…", false, []⟩,
  ⟨"241", "Trade Un…", true, ["- rev. 201…"]⟩,
  ⟨"242", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"243", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"244", "Temporar…", true, []⟩,
  ⟨"245", "Temporar…", true, []⟩,
  ⟨"246", "Temporay…", true, []⟩,
  ⟨"247", "Route A5…", false, []⟩,
  ⟨"248", "County C…", false, []⟩,
  ⟨"249", "County C…", false, []⟩,
  ⟨"25", "Route DR…", false, []⟩,
  ⟨"250", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"251", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"252", "Children…", false, []⟩,
  ⟨"253", "Pollutio…", false, []⟩,
  ⟨"254", "Waste Co…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Health a…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"256", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"257", "Companie…", false, []⟩,
  ⟨"258", "Companie…", false, []⟩,
  ⟨"259", "Road Rac…", true, []⟩,
  ⟨"26", "Leaside …", false, []⟩,
  ⟨"260", "Road Tra…", true, ["- rev.1997…"]⟩,
  ⟨"261", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"264", "Planning…", false, []⟩,
  ⟨"265", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"266", "Agricult…", false, []⟩,
  ⟨"267", "Route B6…", false, []⟩,
  ⟨"268", "Havelock…", false, []⟩,
  ⟨"269", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Statutor…", false, ["Art. 2 r…"]⟩,
  ⟨"270", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"271", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"272", "Price In…", false, []⟩,
  ⟨"273", "Horses P…", false, []⟩,
  ⟨"274", "Horses (…", false, []⟩,
  ⟨"275", "Motor Ve…", false, []⟩
]
private def catalogueNumbers : List String := ["226", "227", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "248", "249", "250", "251", "252", "253", "254", "255", "256", "257", "258", "260", "261", "262", "263", "264", "265", "266", "269", "27", "270", "271", "272", "273", "274", "275"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
