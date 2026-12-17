import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"352", "Local Go…", false, []⟩,
  ⟨"353", "Fertilis…", false, []⟩,
  ⟨"354", "Medicine…", false, []⟩,
  ⟨"355", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"356", "Route C4…", false, []⟩,
  ⟨"357", "Route U1…", false, []⟩,
  ⟨"358", "Pneumoco…", false, []⟩,
  ⟨"359", "Drinking…", true, ["- rev. 200…"]⟩,
  ⟨"36", "One-way …", false, []⟩,
  ⟨"360", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"361", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"362", "Woodhous…", false, []⟩,
  ⟨"363", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"364", "Motor Ve…", false, []⟩,
  ⟨"365", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"366", "Sheep an…", false, ["- rev. wit…"]⟩,
  ⟨"367", "Sheep an…", false, ["- rev. wit…"]⟩,
  ⟨"368", "Countrys…", false, []⟩,
  ⟨"369", "Prohibit…", false, []⟩,
  ⟨"37", "Route A2…", false, []⟩,
  ⟨"370", "On-Stree…", true, ["- rev. 200…"]⟩,
  ⟨"371", "Roads (C…", false, ["Sch. 1 r…"]⟩,
  ⟨"372", "National…", false, []⟩,
  ⟨"373", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"374", "Weighing…", false, ["Reg. F1 …", "Reg. F6 …", "Reg. F9 …", "Sch. F a…"]⟩,
  ⟨"375", "Mines (S…", true, ["- rev. 201…"]⟩,
  ⟨"376", "Dentists…", false, []⟩,
  ⟨"377", "New Driv…", false, []⟩,
  ⟨"378", "Road Tra…", false, []⟩,
  ⟨"379", "Motor Ve…", false, []⟩,
  ⟨"38", "Central …", false, []⟩,
  ⟨"380", "Motor Ve…", false, []⟩,
  ⟨"381", "Motor Ve…", false, []⟩,
  ⟨"382", "One-Way …", false, []⟩,
  ⟨"383", "Olive Oi…", true, ["- rev. SI …"]⟩,
  ⟨"384", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"385", "Local", true, []⟩,
  ⟨"386", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"388", "Cardinal…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

