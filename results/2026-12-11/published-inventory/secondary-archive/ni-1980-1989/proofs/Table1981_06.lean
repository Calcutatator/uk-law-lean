import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"367", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"369", "Suppleme…", false, ["Appl. wi…", "Am. - 19…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 7,…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 26 …", "Reg. 26A…", "Reg. 27 …", "Reg. 28 …", "Reg. 30 …", "Sch. 1 a…", "Sch. 2 r…", "Sch. 2 a…", "Sch. 2A …"]⟩,
  ⟨"37", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"370", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Suppleme…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"372", "Suppleme…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 16 …", "Reg. 19 …", "Reg. 21 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"373", "Suppleme…", false, ["Reg. 1 a…", "Reg. 1A …", "Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"374", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"375", "Social S…", false, []⟩,
  ⟨"376", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"377", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"378", "Prohibit…", false, []⟩,
  ⟨"379", "Superann…", false, []⟩,
  ⟨"38", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"380", "Local", true, []⟩,
  ⟨"381", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"382", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"383", "Alkali, …", false, []⟩,
  ⟨"384", "Local", true, []⟩,
  ⟨"385", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"387", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"388", "Local", true, []⟩,
  ⟨"389", "Official…", false, ["- rev. wit…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"390", "Local", true, []⟩,
  ⟨"391", "Ulster S…", false, []⟩,
  ⟨"392", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"393", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"394", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"395", "Medicine…", false, []⟩,
  ⟨"396", "Artifici…", true, ["- rev. 198…"]⟩,
  ⟨"397", "Roads (1…", false, []⟩,
  ⟨"398", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Agricult…", false, []⟩,
  ⟨"4", "Artifici…", true, ["- rev. 200…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"400", "Medicine…", false, []⟩,
  ⟨"401", "Statutor…", false, []⟩,
  ⟨"402", "Local", true, []⟩,
  ⟨"403", "Local", true, []⟩,
  ⟨"404", "Queen's …", false, []⟩,
  ⟨"405", "Medicine…", false, []⟩,
  ⟨"406", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"407", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"408", "Diseases…", false, []⟩,
  ⟨"409", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"41", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"410", "Local", true, []⟩,
  ⟨"411", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"412", "Tubercul…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "381", "382", "383", "384", "385", "386", "387", "389", "391", "392", "393", "394", "396", "397", "398", "399", "4", "401", "404", "406", "407", "408", "41", "411", "412"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
