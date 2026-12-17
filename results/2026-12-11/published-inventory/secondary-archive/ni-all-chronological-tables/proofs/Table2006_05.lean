import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"335", "Agricult…", false, ["Regs. 4 …"]⟩,
  ⟨"336", "Adoption…", false, []⟩,
  ⟨"337", "Removal,…", false, []⟩,
  ⟨"338", "Penalty …", false, ["Reg. 2 a…"]⟩,
  ⟨"339", "Immobili…", false, []⟩,
  ⟨"34", "Drainage…", true, ["- rev. 201…"]⟩,
  ⟨"340", "Gangmast…", true, ["- rev. 201…"]⟩,
  ⟨"341", "Regulati…", false, []⟩,
  ⟨"342", "Care Tri…", false, []⟩,
  ⟨"343", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"344", "Work and…", false, []⟩,
  ⟨"345", "Radioact…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 s…", "Reg. 7 a…", "Reg. 7 s…"]⟩,
  ⟨"346", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"347", "Traffic …", false, []⟩,
  ⟨"348", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"349", "Fergrove…", false, []⟩,
  ⟨"35", "Measurin…", true, ["- rev. 200…"]⟩,
  ⟨"350", "Prohibit…", false, []⟩,
  ⟨"351", "Food (Em…", false, []⟩,
  ⟨"352", "Pensions…", false, []⟩,
  ⟨"353", "Insuranc…", false, []⟩,
  ⟨"354", "Partners…", true, ["- rev. SI …"]⟩,
  ⟨"355", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"356", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"357", "Employme…", false, []⟩,
  ⟨"358", "Gas Orde…", false, ["Reg. 15 …"]⟩,
  ⟨"359", "Social S…", false, ["Reg. 3 r…", "Reg. 5 r…", "Regs. 9,…", "Reg. 13 …"]⟩,
  ⟨"36", "Weights …", true, ["- rev. 200…"]⟩,
  ⟨"360", "Social S…", false, []⟩,
  ⟨"361", "Statutor…", false, ["Reg. 4 r…"]⟩,
  ⟨"362", "On-Stree…", false, []⟩,
  ⟨"363", "Off-Stre…", false, []⟩,
  ⟨"364", "T10 Cook…", false, []⟩,
  ⟨"365", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"366", "Teachers…", false, []⟩,
  ⟨"367", "Lower Ga…", false, []⟩,
  ⟨"368", "Criminal…", false, []⟩,
  ⟨"369", "Collecti…", false, []⟩,
  ⟨"37", "Pensions…", false, []⟩,
  ⟨"370", "Insolven…", false, []⟩,
  ⟨"371", "Consumer…", false, []⟩,
  ⟨"372", "Maternit…", false, []⟩,
  ⟨"373", "Paternit…", false, []⟩,
  ⟨"374", "Statutor…", false, []⟩
]
private def catalogueNumbers : List String := ["335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347", "348", "35", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "365", "366", "368", "369", "37", "370", "371", "372", "373", "374"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
