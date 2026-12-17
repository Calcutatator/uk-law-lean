import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Parking …", false, []⟩,
  ⟨"316", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"317", "Withdraw…", true, []⟩,
  ⟨"318", "Pension …", false, []⟩,
  ⟨"319", "Seed Mar…", false, []⟩,
  ⟨"32", "Statutor…", false, ["Reg. 3 r…"]⟩,
  ⟨"320", "Corporat…", false, []⟩,
  ⟨"321", "Corporat…", false, []⟩,
  ⟨"322", "Seed Mar…", false, []⟩,
  ⟨"323", "Health P…", false, []⟩,
  ⟨"324", "Agricult…", false, []⟩,
  ⟨"325", "Health P…", false, []⟩,
  ⟨"326", "Health P…", false, []⟩,
  ⟨"327", "Plant He…", false, []⟩,
  ⟨"328", "Withdraw…", true, []⟩,
  ⟨"329", "Withdraw…", true, []⟩,
  ⟨"33", "Employme…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 5 a…"]⟩,
  ⟨"330", "Health a…", false, []⟩,
  ⟨"331", "Corporat…", false, []⟩,
  ⟨"332", "Business…", true, ["- rev. 202…"]⟩,
  ⟨"333", "Alien an…", false, []⟩,
  ⟨"334", "Road Tra…", false, []⟩,
  ⟨"335", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"336", "Road Tra…", false, []⟩,
  ⟨"337", "Withdraw…", true, []⟩,
  ⟨"338", "Regulati…", false, []⟩,
  ⟨"339", "Marketin…", false, []⟩,
  ⟨"34", "Recovery…", false, []⟩,
  ⟨"340", "Carriage…", false, []⟩,
  ⟨"341", "Addition…", false, []⟩,
  ⟨"342", "Financia…", false, ["Sch. am.…"]⟩,
  ⟨"343", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"344", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"345", "Producer…", false, []⟩,
  ⟨"346", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"347", "Social S…", false, []⟩,
  ⟨"348", "Social S…", false, []⟩,
  ⟨"349", "Human Me…", false, []⟩,
  ⟨"35", "Guarante…", false, []⟩,
  ⟨"350", "Human Me…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

