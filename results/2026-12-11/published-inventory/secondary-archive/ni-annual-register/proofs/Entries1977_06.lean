import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Agricult…", false, []⟩,
  ⟨"316", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"317", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"318", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"319", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"320", "Royal Ul…", false, ["Pt. III …"]⟩,
  ⟨"321", "Ulster S…", false, []⟩,
  ⟨"322", "Northern…", true, ["- expired"]⟩,
  ⟨"323", "Rabies (…", true, ["- rev. SI …"]⟩,
  ⟨"324", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"325", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"326", "Local", true, []⟩,
  ⟨"327", "Road Tra…", false, ["Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"328", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"329", "Educatio…", true, ["- spent"]⟩,
  ⟨"33", "Bovine L…", true, ["- rev. 199…"]⟩,
  ⟨"330", "Housing …", false, []⟩,
  ⟨"331", "Housing …", false, []⟩,
  ⟨"332", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"333", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"334", "Social S…", false, []⟩,
  ⟨"335", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"337", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"338", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"339", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"34", "Companie…", false, []⟩,
  ⟨"340", "Enterpri…", false, []⟩,
  ⟨"341", "Local", true, []⟩,
  ⟨"342", "Fuel Con…", true, ["- spent"]⟩,
  ⟨"343", "Family L…", false, []⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "Royal Ul…", false, []⟩,
  ⟨"346", "Ulster S…", false, []⟩,
  ⟨"347", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"348", "Commissi…", true, ["- rev. 198…"]⟩,
  ⟨"349", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"35", "Preventi…", false, ["Am. - 19…"]⟩,
  ⟨"350", "Petty Se…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .local, .spent, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

