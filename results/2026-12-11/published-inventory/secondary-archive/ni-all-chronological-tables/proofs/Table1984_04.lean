import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"331", "Universi…", false, []⟩,
  ⟨"332", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Health a…", false, []⟩,
  ⟨"334", "Building…", false, []⟩,
  ⟨"335", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"337", "Linen an…", false, []⟩,
  ⟨"338", "Route B2…", false, []⟩,
  ⟨"339", "Finnis D…", false, []⟩,
  ⟨"34", "Taxis (C…", false, []⟩,
  ⟨"340", "Pensions…", false, []⟩,
  ⟨"341", "Trunk Ro…", false, []⟩,
  ⟨"342", "Access t…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"343", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"344", "Water (T…", true, ["- spent"]⟩,
  ⟨"345", "Dogs (Gr…", false, []⟩,
  ⟨"346", "Control …", false, []⟩,
  ⟨"347", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Suppleme…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"35", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"351", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"352", "Cheese (…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Misuse o…", false, []⟩,
  ⟨"354", "Rules of…", false, []⟩,
  ⟨"355", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Social S…", false, []⟩,
  ⟨"357", "Taxis (A…", false, []⟩,
  ⟨"358", "Route DR…", false, []⟩,
  ⟨"359", "Music Ha…", false, []⟩,
  ⟨"36", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"360", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"363", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"364", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"365", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"366", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"367", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Building…", false, []⟩,
  ⟨"369", "Fees (In…", false, []⟩,
  ⟨"37", "Route IN…", false, []⟩,
  ⟨"370", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Social S…", false, []⟩,
  ⟨"373", "Social S…", false, ["Reg. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["331", "332", "333", "334", "335", "336", "337", "34", "340", "342", "343", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "373"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
