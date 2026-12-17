import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Suppleme…", false, ["Am. - 19…", "Reg. 1 a…", "Regs. 2 …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…"]⟩,
  ⟨"424", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"425", "Local", true, []⟩,
  ⟨"426", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Child Be…", false, []⟩,
  ⟨"428", "Motor Cy…", true, ["- rev. 198…"]⟩,
  ⟨"429", "Remand (…", false, []⟩,
  ⟨"43", "Firearms…", true, ["- rev. SI …"]⟩,
  ⟨"430", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"431", "One-Way …", false, ["Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"432", "Local", true, []⟩,
  ⟨"433", "Rules of…", false, []⟩,
  ⟨"434", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"435", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"436", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"437", "Commissi…", false, ["- rev. wit…"]⟩,
  ⟨"438", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"439", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"440", "Census (…", true, ["- rev. 199…"]⟩,
  ⟨"441", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"442", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"443", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"444", "Coroners…", false, []⟩,
  ⟨"445", "Motor Cy…", true, ["- rev. 198…"]⟩,
  ⟨"446", "Medicine…", false, []⟩,
  ⟨"447", "Chrysant…", true, ["- expired"]⟩,
  ⟨"448", "Remand (…", false, []⟩,
  ⟨"449", "Prohibit…", false, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"450", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"451", "Social S…", false, []⟩,
  ⟨"452", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"453", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"454", "Sea Fish…", false, ["Am. - 19…"]⟩,
  ⟨"455", "Sea Fish…", true, ["- rev. 198…"]⟩,
  ⟨"456", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"457", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"458", "Communit…", true, ["- rev. 198…"]⟩,
  ⟨"459", "Nurses (…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .local, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

