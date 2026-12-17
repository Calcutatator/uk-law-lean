import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"382", "Dogs (Fi…", true, ["- rev. 201…"]⟩,
  ⟨"383", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"384", "Bankrupt…", false, []⟩,
  ⟨"385", "One-Way …", false, []⟩,
  ⟨"386", "Prohibit…", false, []⟩,
  ⟨"387", "Social S…", false, ["Am. - 19…", "Mod. - 2…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .local, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

