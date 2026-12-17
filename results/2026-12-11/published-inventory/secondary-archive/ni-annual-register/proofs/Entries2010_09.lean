import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Roads (S…", false, ["Art. 3 r…", "Sch. 1 r…"]⟩,
  ⟨"424", "Control …", false, []⟩,
  ⟨"425", "Control …", false, []⟩,
  ⟨"426", "Wild Bir…", true, ["- rev. 201…"]⟩,
  ⟨"427", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"428", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"429", "Redpoll …", false, []⟩,
  ⟨"43", "Police S…", false, []⟩,
  ⟨"430", "Rules of…", false, []⟩,
  ⟨"431", "Valuatio…", false, ["Reg. 3A …", "Sch. am.…"]⟩,
  ⟨"432", "Clearway…", false, []⟩,
  ⟨"433", "Roads (S…", false, []⟩,
  ⟨"434", "Wild Bir…", false, []⟩,
  ⟨"435", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"436", "Prescrip…", false, []⟩,
  ⟨"44", "Road Rac…", true, []⟩,
  ⟨"45", "Disabled…", false, []⟩,
  ⟨"46", "Police a…", false, []⟩,
  ⟨"47", "Police (…", true, ["- rev. 201…"]⟩,
  ⟨"48", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"49", "Rules of…", false, []⟩,
  ⟨"5", "The Dang…", false, []⟩,
  ⟨"50", "Pensions…", false, []⟩,
  ⟨"51", "Horse Ra…", false, ["`"]⟩,
  ⟨"52", "Justice …", false, []⟩,
  ⟨"53", "Pneumoco…", false, []⟩,
  ⟨"54", "Fish Lab…", true, ["- rev. 201…"]⟩,
  ⟨"55", "Social S…", false, []⟩,
  ⟨"56", "Social S…", false, []⟩,
  ⟨"57", "Scrapie …", false, []⟩,
  ⟨"58", "Social S…", false, []⟩,
  ⟨"59", "Carriage…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 12 …", "Regs. 12…", "Reg. 14 …", "Reg. 17 …", "Reg. 22 …"]⟩,
  ⟨"6", "The Soci…", false, ["Reg. 3 r…"]⟩,
  ⟨"60", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"61", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"62", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …"]⟩,
  ⟨"63", "Rates (D…", false, ["- rev. wit…"]⟩,
  ⟨"64", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"65", "Health a…", false, []⟩,
  ⟨"66", "Rate Rel…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

