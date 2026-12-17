import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"331", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"332", "Prohibit…", false, []⟩,
  ⟨"333", "Registra…", true, ["- rev. 202…"]⟩,
  ⟨"334", "Restrict…", true, ["- rev. 200…"]⟩,
  ⟨"335", "Traffic …", false, []⟩,
  ⟨"336", "Road Tra…", false, []⟩,
  ⟨"337", "Route B2…", false, []⟩,
  ⟨"338", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"339", "Social S…", false, ["Mod. - 2…"]⟩,
  ⟨"34", "One-Way …", false, []⟩,
  ⟨"340", "Miscella…", true, ["- rev. 201…"]⟩,
  ⟨"341", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"342", "Legal Ad…", false, []⟩,
  ⟨"343", "Legal Ai…", false, []⟩,
  ⟨"344", "Road Tra…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Welfare …", false, []⟩,
  ⟨"346", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"347", "Roads (S…", false, []⟩,
  ⟨"348", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"349", "Industri…", false, []⟩,
  ⟨"35", "Artifici…", false, []⟩,
  ⟨"350", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"351", "Habitat …", false, []⟩,
  ⟨"352", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"353", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"356", "One-Way …", false, []⟩,
  ⟨"357", "Moylinn …", false, []⟩,
  ⟨"358", "Prescrip…", false, ["Art. 1 r…", "Art. 8 a…", "Art. 12F…"]⟩,
  ⟨"359", "Medicine…", false, []⟩,
  ⟨"36", "Industri…", false, []⟩,
  ⟨"360", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"361", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"362", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Royal Ul…", false, []⟩,
  ⟨"364", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"365", "Motor Ha…", false, ["Sch. sub…"]⟩,
  ⟨"366", "Noise Ac…", false, []⟩,
  ⟨"367", "Certific…", false, ["Reg. 8 r…"]⟩,
  ⟨"368", "Road Tra…", true, ["- rev. 200…"]⟩,
  ⟨"369", "Road Tra…", false, ["Sch. 1 r…", "Sch. 1 a…"]⟩,
  ⟨"37", "Pensions…", false, []⟩,
  ⟨"370", "Road Tra…", false, []⟩,
  ⟨"371", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"372", "Road Tra…", false, []⟩,
  ⟨"373", "Road Tra…", false, []⟩,
  ⟨"374", "Road Tra…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Sch. 1 a…"]⟩,
  ⟨"375", "Motor Ca…", false, []⟩,
  ⟨"376", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["331", "333", "336", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "349", "35", "350", "351", "352", "353", "354", "355", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
