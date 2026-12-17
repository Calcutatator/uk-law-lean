import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"357", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"358", "Parking …", false, []⟩,
  ⟨"359", "Rates (I…", false, []⟩,
  ⟨"36", "College …", false, []⟩,
  ⟨"360", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"361", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"362", "Waiting …", false, []⟩,
  ⟨"363", "Prohibit…", false, []⟩,
  ⟨"364", "Gas (Des…", false, []⟩,
  ⟨"365", "Remunera…", false, []⟩,
  ⟨"366", "Making A…", false, ["Pt. 3 am…", "Reg. 2 a…", "Reg. 2A …", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Reg. 24 …", "Reg. 25 …", "Reg. 28 …", "Reg. 30 …", "Regs. 30…", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 45A…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 i…", "Sch. 6 i…"]⟩,
  ⟨"367", "Parking …", false, []⟩,
  ⟨"368", "Bus Lane…", false, []⟩,
  ⟨"369", "Insolven…", false, []⟩,
  ⟨"37", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"370", "Derriagh…", false, []⟩,
  ⟨"371", "A1 Hills…", false, []⟩,
  ⟨"372", "Route F1…", false, []⟩,
  ⟨"373", "Sexual O…", false, ["- rev. 202…"]⟩,
  ⟨"374", "Welfare …", false, []⟩,
  ⟨"375", "Benefit …", false, []⟩,
  ⟨"376", "Social S…", false, []⟩,
  ⟨"377", "County C…", false, []⟩,
  ⟨"378", "Richmond…", false, []⟩,
  ⟨"379", "Belfast …", true, ["- rev. 201…"]⟩,
  ⟨"38", "Green Ro…", false, []⟩,
  ⟨"380", "Cycle Ro…", false, []⟩,
  ⟨"381", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"382", "Church S…", false, []⟩,
  ⟨"383", "Baronsco…", false, []⟩,
  ⟨"384", "Health a…", false, []⟩,
  ⟨"385", "Withdraw…", true, []⟩,
  ⟨"386", "Attorney…", false, []⟩,
  ⟨"387", "Justice …", false, []⟩,
  ⟨"388", "Rates (A…", false, []⟩,
  ⟨"389", "Welfare …", false, []⟩,
  ⟨"39", "Moyallan…", true, ["- rev. 201…"]⟩,
  ⟨"390", "Child Su…", false, []⟩,
  ⟨"391", "Further …", false, []⟩,
  ⟨"392", "Groganst…", false, []⟩,
  ⟨"393", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "386", "387", "388", "389", "39", "390", "391", "392", "393"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
