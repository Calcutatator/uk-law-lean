import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Back Str…", false, []⟩,
  ⟨"352", "Betting …", false, []⟩,
  ⟨"353", "Gaming M…", false, []⟩,
  ⟨"354", "Social F…", false, []⟩,
  ⟨"355", "Goods Ve…", false, []⟩,
  ⟨"356", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"357", "Extingui…", false, []⟩,
  ⟨"358", "Temporar…", true, []⟩,
  ⟨"359", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"36", "Solvent …", true, ["- rev. 201…"]⟩,
  ⟨"360", "Motor Ve…", false, []⟩,
  ⟨"361", "Brucello…", false, ["Pt. 3 re…", "Art. 2 a…", "Art. 5 a…", "Art. 16 …", "Art. 20 …", "Sch. 1 a…"]⟩,
  ⟨"362", "Diseases…", false, []⟩,
  ⟨"363", "Tubercul…", false, []⟩,
  ⟨"364", "Brucello…", false, ["Sch. am.…"]⟩,
  ⟨"365", "Diseases…", false, []⟩,
  ⟨"366", "Income S…", false, []⟩,
  ⟨"367", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"368", "Price Ma…", false, ["Art. 2 a…", "Art. 12 …"]⟩,
  ⟨"369", "Price Ma…", true, ["- rev. SI …"]⟩,
  ⟨"37", "Regulati…", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"370", "Weights …", false, []⟩,
  ⟨"371", "Measurin…", false, []⟩,
  ⟨"372", "Plant Pr…", true, ["- rev. 201…"]⟩,
  ⟨"373", "Anti-Soc…", false, []⟩,
  ⟨"374", "Disabili…", false, []⟩,
  ⟨"375", "Magheral…", false, []⟩,
  ⟨"376", "Highfiel…", false, []⟩,
  ⟨"377", "Union Ha…", false, []⟩,
  ⟨"378", "Social S…", false, []⟩,
  ⟨"379", "Police (…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"38", "General …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 m…", "Reg. 3 s…", "Reg. 10 …", "Reg. 10A…", "Reg. 15 …", "Sch. 1 r…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"380", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"381", "Traffic …", false, []⟩,
  ⟨"382", "Footway …", false, []⟩,
  ⟨"383", "Foyle Ar…", false, []⟩,
  ⟨"384", "Police S…", false, []⟩,
  ⟨"385", "Genetica…", false, ["Reg. 2 a…", "Reg. 9 r…", "Sch. am.…"]⟩,
  ⟨"386", "Genetica…", true, ["- rev. 201…"]⟩,
  ⟨"387", "Fishing …", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

