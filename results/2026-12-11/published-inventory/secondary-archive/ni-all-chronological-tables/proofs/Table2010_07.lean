import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"353", "Introduc…", false, []⟩,
  ⟨"354", "Introduc…", false, []⟩,
  ⟨"355", "Animal F…", false, ["Regs. re…", "Reg. 2 a…", "Reg. 4 a…", "Sch. 1 s…"]⟩,
  ⟨"356", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"357", "Roads (S…", false, []⟩,
  ⟨"358", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"359", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"36", "Criminal…", false, []⟩,
  ⟨"360", "Conduct …", false, []⟩,
  ⟨"361", "Public I…", true, ["- rev. 201…"]⟩,
  ⟨"362", "Departme…", false, []⟩,
  ⟨"363", "Cycle Ra…", false, []⟩,
  ⟨"364", "Lower Br…", false, []⟩,
  ⟨"365", "Units of…", false, []⟩,
  ⟨"366", "Weights …", false, []⟩,
  ⟨"367", "Motor Ve…", false, []⟩,
  ⟨"368", "Prohibit…", false, []⟩,
  ⟨"369", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"37", "Non-Dome…", true, ["- rev. 201…"]⟩,
  ⟨"370", "Road Tra…", false, []⟩,
  ⟨"371", "Road Tra…", false, []⟩,
  ⟨"372", "Road Tra…", false, []⟩,
  ⟨"373", "Occupati…", false, ["Regs. 2,…", "Reg. 3 r…"]⟩,
  ⟨"374", "Electric…", false, []⟩,
  ⟨"375", "Health a…", false, []⟩,
  ⟨"376", "Health a…", false, []⟩,
  ⟨"377", "Police S…", false, []⟩,
  ⟨"378", "Social F…", false, []⟩,
  ⟨"379", "Family P…", false, []⟩,
  ⟨"38", "Rates (P…", false, []⟩,
  ⟨"380", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"381", "Rules of…", false, []⟩,
  ⟨"382", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"383", "Educatio…", false, []⟩,
  ⟨"384", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"385", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"386", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Prohibit…", false, []⟩,
  ⟨"388", "Cycle Tr…", false, []⟩,
  ⟨"389", "Parking …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
