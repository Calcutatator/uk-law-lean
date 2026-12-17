import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"363", "Tubercul…", false, []⟩,
  ⟨"364", "Brucello…", false, ["Sch. am.…"]⟩,
  ⟨"365", "Diseases…", false, []⟩,
  ⟨"366", "Income S…", false, []⟩,
  ⟨"367", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"368", "Price Ma…", false, ["Art. 2 a…", "Art. 12 …"]⟩,
  ⟨"369", "Price Ma…", true, ["- rev. SI …"]⟩,
  ⟨"37", "Regulati…", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"370", "Weights …", false, []⟩,
  ⟨"371", "Measurin…", false, []⟩,
  ⟨"372", "Plant Pr…", true, ["- rev. 201…"]⟩,
  ⟨"373", "Anti-Soc…", false, []⟩,
  ⟨"374", "Disabili…", false, []⟩,
  ⟨"375", "Magheral…", false, []⟩,
  ⟨"376", "Highfiel…", false, []⟩,
  ⟨"377", "Union Ha…", false, []⟩,
  ⟨"378", "Social S…", false, []⟩,
  ⟨"379", "Police (…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"38", "General …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 m…", "Reg. 3 s…", "Reg. 10 …", "Reg. 10A…", "Reg. 15 …", "Sch. 1 r…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"380", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"381", "Traffic …", false, []⟩,
  ⟨"382", "Footway …", false, []⟩,
  ⟨"383", "Foyle Ar…", false, []⟩,
  ⟨"384", "Police S…", false, []⟩,
  ⟨"385", "Genetica…", false, ["Reg. 2 a…", "Reg. 9 r…", "Sch. am.…"]⟩,
  ⟨"386", "Genetica…", true, ["- rev. 201…"]⟩,
  ⟨"387", "Fishing …", true, ["- rev. 201…"]⟩,
  ⟨"388", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"389", "Social S…", false, ["Reg. 1 a…", "Regs. 2,…"]⟩,
  ⟨"39", "Tyndale …", false, []⟩,
  ⟨"390", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"391", "Criminal…", false, []⟩,
  ⟨"392", "Criminal…", false, []⟩,
  ⟨"393", "Clearway…", false, []⟩,
  ⟨"394", "Social S…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"395", "Students…", false, ["Reg. 7 r…", "Sch. rev…"]⟩,
  ⟨"396", "Limited …", false, []⟩,
  ⟨"397", "Limited …", false, []⟩,
  ⟨"398", "Limited …", false, []⟩,
  ⟨"399", "Waste an…", false, []⟩,
  ⟨"4", "Prison a…", false, []⟩,
  ⟨"40", "Medicine…", false, []⟩,
  ⟨"400", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"401", "General …", false, []⟩,
  ⟨"402", "Police S…", true, ["- rev. 200…"]⟩,
  ⟨"403", "Police S…", false, []⟩,
  ⟨"404", "Gas (Des…", false, ["Sch. rev…"]⟩,
  ⟨"405", "Common A…", false, []⟩,
  ⟨"406", "Loading …", false, []⟩,
  ⟨"407", "Service …", false, []⟩
]
private def catalogueNumbers : List String := ["363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "378", "379", "38", "380", "383", "384", "385", "386", "387", "388", "389", "390", "391", "392", "394", "395", "396", "397", "398", "399", "4", "401", "402", "403", "404", "405", "407"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
