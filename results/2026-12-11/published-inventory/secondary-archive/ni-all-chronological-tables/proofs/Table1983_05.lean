import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"337", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"338", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"339", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"340", "Level Cr…", false, []⟩,
  ⟨"341", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"342", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"343", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"344", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Local", true, []⟩,
  ⟨"346", "Local", true, []⟩,
  ⟨"347", "Blood Te…", false, []⟩,
  ⟨"348", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Suppleme…", false, []⟩,
  ⟨"35", "Valuatio…", false, []⟩,
  ⟨"350", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"351", "Local", true, []⟩,
  ⟨"352", "Local", true, []⟩,
  ⟨"353", "Local", true, []⟩,
  ⟨"354", "Local", true, []⟩,
  ⟨"355", "Agricult…", true, ["- rev. 200…"]⟩,
  ⟨"356", "Local", true, []⟩,
  ⟨"357", "Secure T…", false, []⟩,
  ⟨"358", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"359", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Social S…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 10 …", "Reg. 13 …", "Regs. 15…"]⟩,
  ⟨"360", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Police C…", false, []⟩,
  ⟨"363", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"364", "Mink (Im…", false, []⟩,
  ⟨"365", "Local", true, []⟩,
  ⟨"366", "Local", true, []⟩,
  ⟨"367", "Motor Ha…", true, ["- rev. 200…"]⟩,
  ⟨"368", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"369", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"37", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"370", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"373", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"374", "Local", true, []⟩,
  ⟨"375", "Local", true, []⟩,
  ⟨"376", "Dogs (19…", false, []⟩,
  ⟨"377", "Dogs (Ex…", false, []⟩,
  ⟨"378", "Dogs (Li…", true, ["- rev. 201…"]⟩,
  ⟨"379", "Dogs (Bl…", false, ["Art. 2 a…"]⟩,
  ⟨"38", "Departme…", false, []⟩,
  ⟨"380", "Dogs (Br…", true, ["- rev. 201…"]⟩,
  ⟨"381", "Guard Do…", false, []⟩,
  ⟨"382", "Dogs (Fi…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["337", "338", "339", "34", "340", "341", "342", "343", "344", "347", "348", "349", "35", "350", "355", "357", "358", "359", "36", "360", "361", "362", "363", "364", "367", "368", "369", "37", "370", "371", "372", "373", "376", "377", "378", "379", "38", "380", "381", "382"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
