import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Educatio…", false, []⟩,
  ⟨"424", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"425", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"426", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"427", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"428", "Rates (R…", true, ["- rev. 200…"]⟩,
  ⟨"429", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Foyle Ar…", false, []⟩,
  ⟨"430", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"431", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"432", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"433", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"434", "Pig Prod…", false, []⟩,
  ⟨"435", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"436", "Weights …", false, ["Reg. 2 r…"]⟩,
  ⟨"437", "Safety R…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Sch. ren…", "Sch. 1 i…", "Sch. 1 r…"]⟩,
  ⟨"438", "Agricult…", true, ["- rev. 198…"]⟩,
  ⟨"439", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"44", "Educatio…", true, ["- rev. 198…"]⟩,
  ⟨"440", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"441", "Local", true, []⟩,
  ⟨"442", "Local", true, []⟩,
  ⟨"443", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"444", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"445", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"446", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"447", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"448", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"449", "Weights …", true, ["- spent"]⟩,
  ⟨"45", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"450", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"451", "Electric…", false, []⟩,
  ⟨"452", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"453", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"454", "Weight a…", true, ["- rev. 198…"]⟩,
  ⟨"455", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"456", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"457", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"458", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"459", "Social S…", true, ["- rev. SI …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

