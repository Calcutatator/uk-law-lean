import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"341", "Local Go…", false, []⟩,
  ⟨"342", "Rates (R…", true, ["- expired"]⟩,
  ⟨"343", "Local Go…", false, ["Am. - SI…", "Sch. rev…"]⟩,
  ⟨"344", "Water an…", true, ["- spent"]⟩,
  ⟨"345", "Health a…", false, []⟩,
  ⟨"346", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"347", "Educatio…", false, []⟩,
  ⟨"348", "County C…", false, ["- rev. 197…"]⟩,
  ⟨"349", "Magistra…", false, ["- rev. 197…"]⟩,
  ⟨"35", "Northern…", false, ["Am. - 19…"]⟩,
  ⟨"350", "Training…", false, ["- rev. 197…"]⟩,
  ⟨"351", "Health a…", false, []⟩,
  ⟨"352", "Vehicle …", true, ["- rev. SI …"]⟩,
  ⟨"353", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"354", "Local", true, []⟩,
  ⟨"355", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"356", "National…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Local Go…", false, []⟩,
  ⟨"358", "National…", true, ["- spent"]⟩,
  ⟨"359", "Local Go…", false, []⟩,
  ⟨"36", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"360", "Health S…", false, []⟩,
  ⟨"361", "Health a…", false, ["Reg. 4 a…"]⟩,
  ⟨"362", "Road Tra…", true, ["- spent"]⟩,
  ⟨"363", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"364", "Pensions…", false, ["Am. - SI…"]⟩,
  ⟨"365", "Increase…", false, []⟩,
  ⟨"366", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"367", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"368", "Teachers…", false, []⟩,
  ⟨"369", "Payment …", true, ["- rev. 197…"]⟩,
  ⟨"37", "Local Go…", false, []⟩,
  ⟨"370", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"371", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"373", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"374", "Rates Re…", true, ["- rev. 200…"]⟩,
  ⟨"375", "Voluntar…", false, ["- rev. wit…"]⟩,
  ⟨"376", "Heating,…", false, ["Am. - 19…"]⟩,
  ⟨"377", "Equipmen…", true, ["- rev. 199…"]⟩,
  ⟨"378", "Maintain…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .expired, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
