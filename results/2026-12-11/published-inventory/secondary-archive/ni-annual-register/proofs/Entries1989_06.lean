import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Industri…", false, []⟩,
  ⟨"317", "Industri…", false, []⟩,
  ⟨"318", "Roads (T…", true, []⟩,
  ⟨"319", "Social S…", false, []⟩,
  ⟨"32", "Vehicle …", false, []⟩,
  ⟨"320", "Docks Re…", true, ["- rev. 201…"]⟩,
  ⟨"321", "Loading …", false, ["Reg. 2 a…", "Reg. 5 r…", "Regs. 7,…"]⟩,
  ⟨"322", "Matrimon…", false, []⟩,
  ⟨"323", "Domestic…", false, []⟩,
  ⟨"324", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Caledon …", false, []⟩,
  ⟨"326", "Income S…", false, ["Reg. 3 r…"]⟩,
  ⟨"327", "Home Pur…", false, []⟩,
  ⟨"328", "Criminal…", false, []⟩,
  ⟨"329", "Criminal…", false, []⟩,
  ⟨"33", "Gas Cyli…", false, []⟩,
  ⟨"330", "Family L…", false, []⟩,
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Former R…", false, []⟩,
  ⟨"333", "Former R…", false, []⟩,
  ⟨"334", "Former R…", false, []⟩,
  ⟨"335", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Industri…", false, []⟩,
  ⟨"337", "Industri…", false, []⟩,
  ⟨"338", "Criminal…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"339", "Route B6…", false, []⟩,
  ⟨"34", "Californ…", false, []⟩,
  ⟨"340", "Route DR…", false, []⟩,
  ⟨"341", "Companie…", false, []⟩,
  ⟨"342", "Roads (T…", true, []⟩,
  ⟨"343", "Rules of…", false, []⟩,
  ⟨"344", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"345", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"346", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"347", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"348", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"349", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Knockwoo…", false, []⟩,
  ⟨"350", "Angling …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

