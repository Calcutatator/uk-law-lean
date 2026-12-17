import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"340", "Legal Ai…", false, []⟩,
  ⟨"341", "Dundrum …", true, ["- rev. 198…"]⟩,
  ⟨"342", "Civil Ev…", false, []⟩,
  ⟨"343", "Health S…", false, ["Reg. 27 …"]⟩,
  ⟨"344", "European…", false, []⟩,
  ⟨"345", "Housing …", false, []⟩,
  ⟨"346", "Housing …", false, []⟩,
  ⟨"347", "Ulster S…", false, []⟩,
  ⟨"348", "Royal Ul…", false, []⟩,
  ⟨"349", "Electora…", false, ["Am.- 198…"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Schedule…", true, ["- rev. 197…"]⟩,
  ⟨"351", "European…", false, ["Am.- 197…"]⟩,
  ⟨"352", "Diseases…", true, ["- rev. 197…"]⟩,
  ⟨"353", "Diseases…", false, ["- rev. 197…"]⟩,
  ⟨"354", "Criminal…", false, []⟩,
  ⟨"355", "Lead in …", true, ["- rev. 197…"]⟩,
  ⟨"356", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"358", "Census o…", false, []⟩,
  ⟨"359", "European…", false, ["Am. - 19…"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"360", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"361", "Abolitio…", true, ["- spent"]⟩,
  ⟨"362", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"363", "European…", true, ["- rev. SI …"]⟩,
  ⟨"364", "Housing …", false, []⟩,
  ⟨"365", "Housing …", false, []⟩,
  ⟨"366", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"367", "Roads (S…", false, ["Am.- 198…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"368", "Local", true, []⟩,
  ⟨"369", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"370", "Local", true, []⟩,
  ⟨"371", "Local", true, []⟩,
  ⟨"372", "Local", true, []⟩,
  ⟨"373", "Local", true, []⟩,
  ⟨"374", "Local", true, []⟩,
  ⟨"375", "Local", true, []⟩,
  ⟨"376", "Local", true, []⟩,
  ⟨"377", "Local", true, []⟩,
  ⟨"378", "No Detai…", true, []⟩,
  ⟨"379", "Firemen'…", true, ["- rev. 197…"]⟩,
  ⟨"38", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"380", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"381", "Poisons …", false, []⟩,
  ⟨"382", "Cattle H…", false, []⟩,
  ⟨"383", "Sheep He…", false, []⟩,
  ⟨"384", "Medicine…", false, []⟩,
  ⟨"39", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"4", "National…", true, ["- rev. 200…"]⟩,
  ⟨"40", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"41", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Increase…", false, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"49", "Payments…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "379", "380", "381", "382", "383", "39", "4", "41", "42", "46", "48", "49"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
