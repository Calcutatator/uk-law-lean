import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"350", "Human Me…", false, []⟩,
  ⟨"351", "Statutor…", false, []⟩,
  ⟨"352", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"353", "Animals …", false, []⟩,
  ⟨"354", "Financia…", false, []⟩,
  ⟨"355", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"356", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"357", "Social S…", false, []⟩,
  ⟨"358", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"359", "Marketin…", false, []⟩,
  ⟨"36", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"360", "Official…", false, []⟩,
  ⟨"37", "Statutor…", false, ["Reg. 3 r…"]⟩
]
private def catalogueNumbers : List String := ["324", "325", "326", "327", "328", "33", "330", "331", "332", "333", "334", "335", "336", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "37"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
