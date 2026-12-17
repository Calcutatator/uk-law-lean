import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"351", "Seed Pot…", true, ["- rev. 201…"]⟩,
  ⟨"352", "Plant He…", false, []⟩,
  ⟨"353", "Cycle Ro…", false, []⟩,
  ⟨"354", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"355", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"356", "Social S…", false, []⟩,
  ⟨"357", "Social S…", false, ["Reg. 6 r…", "Reg. 7 r…", "Reg. 10 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …"]⟩,
  ⟨"358", "Extingui…", false, ["Sch. 2 a…"]⟩,
  ⟨"359", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"36", "Rates (U…", false, ["Sch. am.…"]⟩,
  ⟨"360", "Fire and…", false, []⟩,
  ⟨"361", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"362", "Parking …", false, ["Art. 5 a…", "Art. 6 a…"]⟩,
  ⟨"363", "Foyle Ar…", false, []⟩,
  ⟨"364", "M1/Trunk…", false, []⟩,
  ⟨"365", "Carriage…", false, []⟩,
  ⟨"366", "Control …", false, ["Art. 2 r…", "Art. 3 r…", "Art. 3 a…", "Sch. 2 r…"]⟩,
  ⟨"367", "Debt Rel…", false, []⟩,
  ⟨"368", "Social S…", false, []⟩,
  ⟨"369", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"37", "Bramblew…", false, []⟩,
  ⟨"370", "Justice …", false, []⟩,
  ⟨"371", "Criminal…", false, []⟩,
  ⟨"372", "Further …", false, []⟩,
  ⟨"373", "Landfill…", false, []⟩,
  ⟨"374", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"375", "Local Go…", false, []⟩,
  ⟨"376", "Student …", false, []⟩,
  ⟨"377", "Rates (I…", false, []⟩,
  ⟨"378", "Rates (A…", false, []⟩,
  ⟨"379", "Road Tra…", false, []⟩,
  ⟨"38", "Vegetabl…", true, ["- rev. 201…"]⟩,
  ⟨"380", "Crossbil…", false, []⟩,
  ⟨"381", "Lagmore …", true, ["- rev. 201…"]⟩,
  ⟨"382", "Parking …", false, ["Art. 5 a…", "Art. 6 a…"]⟩,
  ⟨"383", "Social F…", false, ["Reg. 2 r…"]⟩,
  ⟨"384", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"385", "Control …", false, []⟩,
  ⟨"386", "Planning…", false, []⟩,
  ⟨"387", "Planning…", false, []⟩
]
private def catalogueNumbers : List String := ["351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
