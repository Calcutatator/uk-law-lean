import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"316", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"317", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"318", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"320", "Pigs Mar…", false, []⟩,
  ⟨"321", "Training…", true, ["- spent"]⟩,
  ⟨"322", "Medicine…", false, []⟩,
  ⟨"323", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"324", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"325", "Payments…", true, ["- rev. 197…"]⟩,
  ⟨"326", "Local", true, []⟩,
  ⟨"327", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"328", "Intoxica…", true, ["- spent"]⟩,
  ⟨"329", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"33", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"331", "Road Tra…", true, ["- spent"]⟩,
  ⟨"332", "Explosiv…", false, ["Regs. Co…", "Am.- 197…"]⟩,
  ⟨"333", "Cooking …", false, []⟩,
  ⟨"334", "Premium …", true, ["- rev. 197…"]⟩,
  ⟨"335", "Payments…", false, []⟩,
  ⟨"336", "Catering…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Catering…", true, ["- rev. 197…"]⟩,
  ⟨"338", "Suppleme…", false, []⟩,
  ⟨"339", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Jurors (…", true, ["- rev. 197…"]⟩,
  ⟨"340", "Milk Rec…", true, ["- rev. 197…"]⟩,
  ⟨"341", "National…", true, ["- spent"]⟩,
  ⟨"342", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"343", "Health S…", true, ["- spent"]⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "Local", true, []⟩,
  ⟨"346", "Local", true, []⟩,
  ⟨"347", "Petty Se…", false, []⟩,
  ⟨"348", "Petty Se…", false, ["Am.- 197…"]⟩,
  ⟨"349", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"35", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"350", "National…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

