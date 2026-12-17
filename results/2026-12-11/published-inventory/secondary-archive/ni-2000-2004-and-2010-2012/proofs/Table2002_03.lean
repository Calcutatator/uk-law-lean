import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"254", "Social S…", false, []⟩,
  ⟨"255", "County C…", false, []⟩,
  ⟨"256", "Motor Ve…", false, []⟩,
  ⟨"257", "Seeds (F…", true, ["- rev. 200…"]⟩,
  ⟨"258", "Police S…", false, []⟩,
  ⟨"259", "Welfare …", false, []⟩,
  ⟨"26", "Rates (R…", false, []⟩,
  ⟨"260", "Royal Ul…", false, ["Reg. 3 a…", "Reg. 5 a…", "Reg. 11 …", "Reg. 11A…"]⟩,
  ⟨"261", "Insolven…", false, []⟩,
  ⟨"262", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"263", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"264", "Food for…", true, ["- rev. 200…"]⟩,
  ⟨"265", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"266", "General …", true, ["- rev. 200…"]⟩,
  ⟨"267", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"268", "Stakehol…", false, []⟩,
  ⟨"269", "Plant He…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"270", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"271", "Controll…", false, ["Regs. mo…", "Reg. 1 a…", "Reg. 2 a…", "Regs 2 -…", "Reg. 33 …"]⟩,
  ⟨"272", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"273", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"274", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Social S…", false, []⟩,
  ⟨"276", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"277", "Cycle Tr…", false, []⟩,
  ⟨"278", "Bovines …", true, ["- rev. 200…"]⟩,
  ⟨"279", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"28", "Sulphur …", false, ["- rev. wit…"]⟩,
  ⟨"280", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"281", "Bus Lane…", false, []⟩,
  ⟨"282", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"283", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"284", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"285", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"286", "Part-tim…", false, []⟩,
  ⟨"287", "On-Stree…", false, []⟩,
  ⟨"288", "Prohibit…", false, []⟩,
  ⟨"289", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Marketin…", false, ["- rev. wit…"]⟩,
  ⟨"290", "Parking …", false, []⟩,
  ⟨"291", "Gas Orde…", false, []⟩,
  ⟨"292", "Regulati…", false, []⟩,
  ⟨"293", "Food (Pe…", true, ["- rev. 200…"]⟩,
  ⟨"294", "Motor Ve…", false, []⟩,
  ⟨"295", "Social S…", false, ["Reg. 3 r…"]⟩
]
private def catalogueNumbers : List String := ["254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "278", "279", "28", "280", "283", "284", "285", "286", "289", "29", "291", "292", "293", "294", "295"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
