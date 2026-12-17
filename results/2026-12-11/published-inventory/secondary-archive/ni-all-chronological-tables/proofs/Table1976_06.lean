import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"346", "Legal Ai…", false, []⟩,
  ⟨"347", "Legal Ad…", false, []⟩,
  ⟨"348", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"349", "Local", true, []⟩,
  ⟨"35", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"350", "Local", true, []⟩,
  ⟨"351", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"352", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"353", "Employme…", false, []⟩,
  ⟨"354", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"355", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"356", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Soft Dri…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 4 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 8 a…", "Reg. 13 …", "Reg. 16 …", "Reg. 17 …", "Sch. 1 r…", "Schs. 2,…"]⟩,
  ⟨"358", "Local", true, []⟩,
  ⟨"359", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Medicine…", true, ["- rev. SI …"]⟩,
  ⟨"360", "Local", true, []⟩,
  ⟨"361", "Roads (T…", true, ["- expired"]⟩,
  ⟨"362", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"364", "No Recor…", true, []⟩,
  ⟨"365", "County C…", false, []⟩,
  ⟨"366", "County C…", false, []⟩,
  ⟨"367", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"369", "Explosiv…", false, ["Regs. 7,…", "Appl. wi…"]⟩,
  ⟨"37", "Medicine…", false, []⟩,
  ⟨"370", "Medicine…", false, []⟩,
  ⟨"371", "Street T…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Local", true, []⟩,
  ⟨"373", "Local", true, []⟩,
  ⟨"374", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Carriage…", false, ["Reg. 2 s…", "Reg. 2 a…"]⟩,
  ⟨"376", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"377", "Meat Shi…", false, []⟩,
  ⟨"378", "Crystice…", true, ["- rev. 198…"]⟩,
  ⟨"379", "Slaughte…", false, ["Sch. 2 s…"]⟩,
  ⟨"38", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"380", "Pigs Mar…", false, []⟩,
  ⟨"381", "Local", true, []⟩,
  ⟨"382", "Colourin…", true, ["- rev. 199…"]⟩,
  ⟨"383", "Sheep He…", false, []⟩,
  ⟨"384", "Housing …", false, []⟩,
  ⟨"385", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"386", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"387", "Honey Re…", true, ["- rev. 200…"]⟩,
  ⟨"388", "Local", true, []⟩,
  ⟨"389", "Local", true, []⟩,
  ⟨"39", "Administ…", true, ["- spent"]⟩,
  ⟨"390", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"391", "Industri…", false, []⟩,
  ⟨"392", "Judgemen…", true, ["- rev. 197…"]⟩,
  ⟨"393", "Pig Reco…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Live Sto…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["346", "347", "348", "35", "351", "352", "353", "354", "355", "356", "357", "359", "362", "363", "364", "365", "366", "367", "368", "369", "371", "374", "375", "376", "377", "378", "379", "38", "380", "382", "383", "384", "385", "386", "387", "39", "391", "392", "393", "394"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
