import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"357", "Jobseeke…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Social S…", false, ["Reg. 2 r…", "Reg. 7 r…", "Reg. 11 …", "Reg. 17 …", "Reg. 27 …", "Reg. 34 …", "Reg. 35 …"]⟩,
  ⟨"359", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"36", "Route C.…", false, []⟩,
  ⟨"360", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"361", "Specifie…", false, []⟩,
  ⟨"362", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"363", "Educatio…", false, ["Regs. 2,…"]⟩,
  ⟨"364", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"365", "Trunk Ro…", false, []⟩,
  ⟨"366", "Falls Ro…", false, []⟩,
  ⟨"367", "Temporar…", true, []⟩,
  ⟨"368", "Control …", false, []⟩,
  ⟨"369", "Harbour …", true, ["- rev. 200…"]⟩,
  ⟨"37", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"370", "Woodstoc…", false, []⟩,
  ⟨"371", "Woodstoc…", false, []⟩,
  ⟨"372", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"373", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"374", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"375", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"376", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"378", "Route U8…", false, []⟩,
  ⟨"379", "College …", false, ["Reg. 85A…"]⟩,
  ⟨"38", "Public U…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Route B1…", false, []⟩,
  ⟨"381", "Route A2…", false, []⟩,
  ⟨"382", "General …", false, []⟩,
  ⟨"383", "Food Lab…", false, ["- rev. wit…"]⟩,
  ⟨"384", "Food (Lo…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"385", "Bread an…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Road Rac…", true, []⟩,
  ⟨"387", "Repairs …", false, []⟩,
  ⟨"388", "Creggan …", false, []⟩,
  ⟨"389", "Bovine E…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Regs. 9,…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Schs. 1-…", "Sch. 7 a…"]⟩,
  ⟨"39", "Experime…", false, []⟩,
  ⟨"390", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Explosiv…", true, ["- rev. 199…"]⟩,
  ⟨"392", "Traffic …", false, []⟩,
  ⟨"393", "Pharmace…", false, []⟩,
  ⟨"394", "Animal T…", false, []⟩,
  ⟨"395", "Medicine…", false, []⟩,
  ⟨"396", "Medicine…", false, ["- rev. 199…"]⟩,
  ⟨"397", "Medicine…", false, []⟩,
  ⟨"398", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"399", "Diseases…", false, []⟩,
  ⟨"4", "Royal Ul…", false, []⟩,
  ⟨"40", "Criminal…", false, ["Art. 2 a…"]⟩,
  ⟨"400", "Johne's …", false, []⟩,
  ⟨"401", "Jobseeke…", false, []⟩,
  ⟨"402", "Temporar…", true, []⟩,
  ⟨"403", "Beef (Em…", false, []⟩,
  ⟨"404", "Fresh Me…", true, ["- rev. 200…"]⟩,
  ⟨"405", "Income-R…", false, ["Reg. 1 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 8 r…"]⟩,
  ⟨"406", "Temporar…", true, []⟩
]
private def catalogueNumbers : List String := ["357", "358", "359", "360", "361", "362", "363", "364", "367", "368", "369", "37", "372", "373", "374", "375", "376", "377", "38", "382", "383", "384", "385", "387", "389", "39", "390", "391", "392", "393", "398", "399", "4", "40", "400", "401", "403", "404", "405", "406"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel
