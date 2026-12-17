import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"232", "Police (…", false, []⟩,
  ⟨"233", "Gaming (…", false, []⟩,
  ⟨"234", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"235", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"236", "Street W…", false, []⟩,
  ⟨"237", "Police (…", false, []⟩,
  ⟨"238", "Killymoy…", false, []⟩,
  ⟨"239", "Health a…", false, []⟩,
  ⟨"24", "Disabili…", false, []⟩,
  ⟨"240", "Air Qual…", true, ["- rev. 200…"]⟩,
  ⟨"241", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"242", "Infected…", false, []⟩,
  ⟨"243", "Infected…", true, ["- rev. 200…"]⟩,
  ⟨"244", "Welfare …", false, []⟩,
  ⟨"245", "Route U1…", false, []⟩,
  ⟨"246", "Fruithil…", false, []⟩,
  ⟨"247", "Morrows …", false, []⟩,
  ⟨"248", "Tirowen …", false, []⟩,
  ⟨"249", "Bangor (…", false, []⟩,
  ⟨"25", "Route B1…", false, []⟩,
  ⟨"250", "Groomspo…", false, []⟩,
  ⟨"251", "Ballycas…", false, []⟩,
  ⟨"252", "Rathlin …", false, []⟩,
  ⟨"253", "Audit an…", false, []⟩,
  ⟨"254", "Decision…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Registra…", false, []⟩,
  ⟨"256", "Social S…", false, ["Reg. 2 r…", "Reg. 6 r…", "Reg. 12 …", "Reg. 17 …"]⟩,
  ⟨"257", "Sweetene…", true, ["- rev. 200…"]⟩,
  ⟨"258", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"259", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"26", "Granvill…", false, []⟩,
  ⟨"260", "Cycle Ro…", false, ["Art. 1 r…", "Arts. 2 …", "Art. 8 r…", "Sch. 2 a…", "Sch. 3 a…", "Schs. re…"]⟩,
  ⟨"261", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…"]⟩,
  ⟨"262", "Road Rac…", true, []⟩,
  ⟨"263", "Rules of…", false, []⟩,
  ⟨"264", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"265", "Justice …", false, []⟩,
  ⟨"266", "Bus Lane…", false, []⟩,
  ⟨"267", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"268", "Whole of…", false, []⟩,
  ⟨"269", "On-Stree…", false, []⟩,
  ⟨"27", "Bridge S…", false, []⟩,
  ⟨"270", "Housing …", false, []⟩,
  ⟨"271", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"272", "County C…", false, []⟩,
  ⟨"273", "Food Sup…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 12 …", "Schs. 1,…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"274", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 3ZA…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Sch. 2. …"]⟩,
  ⟨"275", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"276", "Statutor…", false, []⟩,
  ⟨"277", "Statutor…", true, ["- rev. 201…"]⟩,
  ⟨"278", "Urban Wa…", true, ["- rev. 200…"]⟩,
  ⟨"279", "Crown Co…", false, []⟩,
  ⟨"28", "State Pe…", false, ["Regs. mo…", "Appl. wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 1A …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 4 r…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 m…", "Reg. 7 a…", "Reg. 7 m…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Regs. 13…", "Reg. 13A…", "Reg. 13B…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 17A…", "Reg. 17B…", "Reg. 17Z…", "Reg. 18 …", "Reg. 19 …", "Reg. 22 …", "Reg. 24A…", "Reg. 24 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 2A …", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3A …", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 a…"]⟩
]
private def catalogueNumbers : List String := ["232", "233", "234", "235", "236", "237", "239", "24", "240", "241", "242", "243", "244", "249", "250", "251", "252", "253", "254", "255", "256", "257", "259", "261", "263", "264", "265", "267", "268", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
