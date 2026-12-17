import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"352", "Snares O…", false, []⟩,
  ⟨"353", "Criminal…", true, ["- rev. SI …"]⟩,
  ⟨"354", "Human Me…", false, []⟩,
  ⟨"355", "New Fire…", false, []⟩,
  ⟨"356", "Attorney…", false, []⟩,
  ⟨"357", "Motor Ve…", false, []⟩,
  ⟨"358", "Justice …", false, []⟩,
  ⟨"359", "Legal Ai…", false, []⟩,
  ⟨"36", "Fair Emp…", true, ["- rev. 201…"]⟩,
  ⟨"360", "Police (…", false, []⟩,
  ⟨"361", "Charitie…", false, []⟩,
  ⟨"362", "Attorney…", false, []⟩,
  ⟨"363", "Water Qu…", true, ["- rev. 201…"]⟩,
  ⟨"364", "Charitie…", false, []⟩,
  ⟨"365", "Natural …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 13 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 24 …", "Reg. 33 …", "Reg. 35 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 7 a…", "Sch. 8 r…", "Sch. 9 a…", "Sch. 10 …", "Sch. 11 …"]⟩,
  ⟨"366", "Private …", true, ["- rev. 201…"]⟩,
  ⟨"367", "Smoke Co…", false, []⟩,
  ⟨"368", "Rules of…", false, []⟩,
  ⟨"369", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"37", "Loading …", false, []⟩,
  ⟨"370", "Victim C…", false, []⟩,
  ⟨"371", "Renewabl…", false, []⟩,
  ⟨"372", "Occupati…", false, []⟩,
  ⟨"373", "U125 Old…", false, []⟩,
  ⟨"374", "U6076 Cl…", false, []⟩,
  ⟨"375", "Roads (S…", false, []⟩,
  ⟨"376", "Human Tr…", false, []⟩,
  ⟨"377", "Cycle Ro…", false, []⟩,
  ⟨"378", "Parking …", false, ["Art. 3 a…", "Art. 5 r…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"379", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"38", "Taxis (A…", false, []⟩,
  ⟨"380", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"381", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"382", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"383", "Charitie…", false, []⟩,
  ⟨"384", "Charitie…", false, []⟩,
  ⟨"385", "Charitie…", false, []⟩,
  ⟨"386", "Waste Ma…", false, []⟩,
  ⟨"387", "Storage …", false, []⟩,
  ⟨"388", "Storage …", false, []⟩
]
private def catalogueNumbers : List String := ["352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "388"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
