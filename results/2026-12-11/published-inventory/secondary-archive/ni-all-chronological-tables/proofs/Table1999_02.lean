import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"189", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"19", "Rules of…", false, []⟩,
  ⟨"190", "Local Go…", false, []⟩,
  ⟨"191", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"192", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Meat Pro…", true, ["- rev. 201…"]⟩,
  ⟨"194", "Importat…", false, []⟩,
  ⟨"195", "Glenbank…", false, []⟩,
  ⟨"196", "Disabili…", false, []⟩,
  ⟨"197", "Road Rac…", true, []⟩,
  ⟨"198", "Carwood …", false, []⟩,
  ⟨"199", "Social S…", false, []⟩,
  ⟨"2", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"20", "Register…", false, []⟩,
  ⟨"200", "Legal Ad…", false, []⟩,
  ⟨"201", "Commerci…", false, []⟩,
  ⟨"202", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"203", "Ballygow…", false, []⟩,
  ⟨"204", "Diseases…", false, []⟩,
  ⟨"205", "Poultry …", false, []⟩,
  ⟨"206", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"207", "Social S…", false, []⟩,
  ⟨"208", "Countrys…", false, ["- rev. wit…"]⟩,
  ⟨"209", "Medicine…", false, []⟩,
  ⟨"21", "Wills an…", false, []⟩,
  ⟨"210", "Prescrip…", false, []⟩,
  ⟨"211", "Regency …", false, []⟩,
  ⟨"212", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"213", "College …", false, []⟩,
  ⟨"214", "Ballarat…", false, []⟩,
  ⟨"215", "Beechvie…", false, []⟩,
  ⟨"216", "Sweetene…", false, []⟩,
  ⟨"217", "Pharmace…", false, []⟩,
  ⟨"218", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"219", "Medicine…", false, []⟩,
  ⟨"22", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"220", "Social S…", false, []⟩,
  ⟨"221", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"222", "Educatio…", false, []⟩,
  ⟨"223", "Magistra…", false, []⟩,
  ⟨"224", "Magistra…", true, ["- rev. 200…"]⟩,
  ⟨"225", "Social S…", false, ["Appl. wi…", "Regs. 4,…", "Reg. 8A …", "Regs. 10…", "Reg. 24 …", "Regs. 28…", "Reg. 31 …", "Regs. 32…"]⟩,
  ⟨"226", "Child Su…", false, ["Regs. 4,…", "Reg. 9A …", "Regs. 10…", "Reg. 28 …", "Reg. 30 …"]⟩,
  ⟨"227", "Road Rac…", true, []⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Route U6…", false, []⟩,
  ⟨"23", "Trunk Ro…", false, []⟩,
  ⟨"230", "Criminal…", false, []⟩,
  ⟨"231", "Horse Ra…", true, ["- rev. 200…"]⟩,
  ⟨"232", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"233", "Legal Ai…", false, ["Rule 2A …", "Rule 3 s…", "Sch. am.…", "Sch. For…"]⟩,
  ⟨"234", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"235", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"236", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"237", "Organic …", false, ["- rev. wit…"]⟩,
  ⟨"238", "Road Rac…", true, []⟩,
  ⟨"239", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"24", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"240", "Motorway…", true, ["- rev. 201…"]⟩,
  ⟨"241", "Legal Ai…", false, []⟩
]
private def catalogueNumbers : List String := ["189", "19", "190", "192", "193", "194", "196", "199", "2", "20", "200", "201", "202", "204", "205", "207", "208", "21", "212", "216", "217", "218", "220", "221", "222", "223", "224", "225", "226", "230", "231", "232", "233", "234", "235", "236", "237", "239", "24", "241"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
