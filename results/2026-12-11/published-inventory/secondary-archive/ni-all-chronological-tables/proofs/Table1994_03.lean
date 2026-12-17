import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"234", "Social S…", false, []⟩,
  ⟨"235", "Medicine…", false, []⟩,
  ⟨"236", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"237", "Private …", true, ["- rev. 200…"]⟩,
  ⟨"238", "School A…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Off shor…", true, ["- rev. 199…"]⟩,
  ⟨"24", "Register…", false, []⟩,
  ⟨"240", "Motor Ve…", false, []⟩,
  ⟨"241", "On-Stree…", false, []⟩,
  ⟨"242", "Road Rac…", true, []⟩,
  ⟨"243", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"244", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"245", "Temporar…", true, []⟩,
  ⟨"246", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"247", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"248", "Road Rac…", true, []⟩,
  ⟨"249", "Road Rac…", true, []⟩,
  ⟨"25", "Route U1…", false, []⟩,
  ⟨"250", "Vegetabl…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Beet See…", true, ["- rev. 200…"]⟩,
  ⟨"252", "Fodder P…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Seeds (R…", false, ["- rev. wit…"]⟩,
  ⟨"254", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"256", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"257", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"258", "Curricul…", false, []⟩,
  ⟨"259", "Child Su…", false, []⟩,
  ⟨"26", "Insolven…", false, []⟩,
  ⟨"260", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"261", "Protecte…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Social S…", false, ["Mod. - 1…"]⟩,
  ⟨"263", "Social S…", false, ["Regs. 2,…"]⟩,
  ⟨"264", "Curricul…", false, ["Rev. in …"]⟩,
  ⟨"265", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"266", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"267", "Road Rac…", true, []⟩,
  ⟨"268", "Road Rac…", true, []⟩,
  ⟨"269", "Social S…", false, []⟩,
  ⟨"27", "Control …", false, []⟩,
  ⟨"270", "Flavouri…", true, ["- rev. 201…"]⟩,
  ⟨"271", "Statutor…", false, ["Reg. 3 a…", "Reg. 8 r…"]⟩,
  ⟨"272", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"273", "Industri…", false, []⟩,
  ⟨"274", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Northern…", false, []⟩,
  ⟨"276", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"277", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"278", "Judgemen…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["234", "237", "238", "239", "24", "240", "241", "243", "244", "246", "247", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
