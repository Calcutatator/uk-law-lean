import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Industri…", false, []⟩,
  ⟨"351", "Royal Ul…", false, []⟩,
  ⟨"352", "Ulster S…", false, []⟩,
  ⟨"353", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"354", "Electora…", true, ["- rev. 198…"]⟩,
  ⟨"355", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"356", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"357", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"358", "Catering…", true, ["- rev. w.e…"]⟩,
  ⟨"359", "Catering…", true, ["- rev. w.e…"]⟩,
  ⟨"36", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"360", "Local", true, []⟩,
  ⟨"361", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"363", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"364", "Pensions…", false, []⟩,
  ⟨"365", "Pensions…", false, []⟩,
  ⟨"366", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"367", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"368", "One-Way …", false, ["Art. 4 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"369", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"37", "Child Be…", false, ["Reg. 2 -…"]⟩,
  ⟨"370", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"371", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"372", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"373", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"374", "Administ…", true, ["- spent"]⟩,
  ⟨"375", "Family I…", false, ["Am. - 19…", "Reg. 1 a…", "Reg. 1A …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …", "Reg. 10 …", "Regs. 11…", "Reg. 11A…"]⟩,
  ⟨"376", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"377", "Wild Bir…", false, []⟩,
  ⟨"378", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"379", "Domestic…", false, []⟩,
  ⟨"38", "Readymad…", true, ["- rev. w.e…"]⟩,
  ⟨"380", "Preserve…", true, ["- rev. 198…"]⟩,
  ⟨"381", "Suppleme…", false, ["Am.- 198…"]⟩,
  ⟨"382", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"383", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"384", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"385", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"387", "Institut…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
