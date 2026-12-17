import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"351", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"352", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"353", "Cycle Ro…", false, []⟩,
  ⟨"354", "Motor Ve…", false, []⟩,
  ⟨"355", "Motor Ve…", false, []⟩,
  ⟨"356", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"357", "Loading …", false, []⟩,
  ⟨"358", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"359", "Tullynac…", false, []⟩,
  ⟨"36", "Statutor…", false, []⟩,
  ⟨"360", "Templemo…", false, []⟩,
  ⟨"361", "C156 (Un…", false, []⟩,
  ⟨"362", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"363", "Loading …", false, []⟩,
  ⟨"364", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"365", "Scheme f…", false, []⟩,
  ⟨"366", "Construc…", false, []⟩,
  ⟨"367", "Construc…", false, []⟩,
  ⟨"368", "Conserva…", false, []⟩,
  ⟨"369", "Social F…", false, []⟩,
  ⟨"37", "Statutor…", false, []⟩,
  ⟨"370", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"371", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"372", "Pensions…", false, []⟩,
  ⟨"373", "Tenancy …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 12 …", "Sch. 1 a…"]⟩,
  ⟨"374", "Child Su…", false, []⟩,
  ⟨"375", "Building…", false, []⟩,
  ⟨"376", "Police a…", false, []⟩,
  ⟨"377", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"378", "Travelli…", false, []⟩,
  ⟨"379", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"38", "Street L…", false, []⟩,
  ⟨"380", "Social S…", false, []⟩,
  ⟨"381", "Electric…", false, []⟩,
  ⟨"382", "Off-Stre…", false, []⟩,
  ⟨"383", "Bluetong…", false, []⟩,
  ⟨"384", "Material…", false, ["Pt. 7A i…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 10A…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Reg. 23 …", "Reg. 26 …", "Regs. 27…", "Sch. 1 r…", "Sch. 2 i…", "Sch. 2 a…"]⟩,
  ⟨"385", "Electric…", true, ["- rev. 202…"]⟩,
  ⟨"386", "Welfare …", false, []⟩,
  ⟨"387", "Welfare …", false, []⟩
]
private def catalogueNumbers : List String := ["351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
