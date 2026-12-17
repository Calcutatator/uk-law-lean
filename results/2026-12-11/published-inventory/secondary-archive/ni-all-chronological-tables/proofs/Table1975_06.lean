import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"351", "Linen an…", true, ["- spent"]⟩,
  ⟨"352", "Wholesal…", true, ["- spent"]⟩,
  ⟨"353", "General …", true, ["- spent"]⟩,
  ⟨"354", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"355", "Housing …", false, []⟩,
  ⟨"356", "Sheep He…", false, []⟩,
  ⟨"357", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"358", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"359", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"36", "Mines (N…", true, ["- rev. 198…"]⟩,
  ⟨"360", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"361", "Coarse F…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"363", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"364", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"365", "Social S…", false, []⟩,
  ⟨"366", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"367", "Medicine…", false, []⟩,
  ⟨"368", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"369", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"37", "Miscella…", true, ["- spent"]⟩,
  ⟨"370", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"371", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Health a…", false, ["Am. - 19…", "Regs. 1 …", "Regs. 18…", "Regs. 23…", "Schs. 1,…", "Sch. 3 r…"]⟩,
  ⟨"373", "European…", true, ["- rev. 198…"]⟩,
  ⟨"374", "Judicial…", false, []⟩,
  ⟨"375", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"376", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"38", "Pensions…", false, ["Am. - 19…"]⟩,
  ⟨"39", "Employer…", false, []⟩,
  ⟨"4", "Pensions…", false, []⟩,
  ⟨"40", "Pencils …", true, ["- rev. SI …"]⟩,
  ⟨"41", "Sheep He…", false, []⟩,
  ⟨"42", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Road Tra…", true, ["- spent"]⟩,
  ⟨"44", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"45", "Teachers…", false, []⟩,
  ⟨"46", "Industri…", false, []⟩,
  ⟨"47", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"48", "National…", false, ["Reg. 2 a…"]⟩,
  ⟨"49", "Nurses a…", false, []⟩
]
private def catalogueNumbers : List String := ["351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "38", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
