import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Road Rac…", true, []⟩,
  ⟨"316", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"317", "Cereal S…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Income S…", false, ["Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Sch. 1 r…"]⟩,
  ⟨"319", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Social S…", false, []⟩,
  ⟨"321", "Farm Bus…", false, ["Art. 5 s…", "Art. 6 a…", "Sch. am.…"]⟩,
  ⟨"322", "Roads (S…", false, ["Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"323", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"324", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Statutor…", false, []⟩,
  ⟨"326", "Social S…", false, ["Reg. 2 r…", "Reg. 4 s…"]⟩,
  ⟨"327", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"328", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"329", "Housing …", false, []⟩,
  ⟨"33", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"330", "Drumgor …", false, []⟩,
  ⟨"331", "St. Andr…", false, []⟩,
  ⟨"332", "Erskine …", false, []⟩,
  ⟨"333", "Roads (T…", true, []⟩,
  ⟨"334", "Roads (T…", true, []⟩,
  ⟨"335", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Benview …", false, []⟩,
  ⟨"337", "Highpark…", false, []⟩,
  ⟨"338", "Bankmore…", false, []⟩,
  ⟨"339", "Artifici…", false, ["Saved - …", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 5 a…", "Regs. 6,…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Regs. 10…", "Reg.16 a…", "Reg. 62 …"]⟩,
  ⟨"34", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"340", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"341", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"342", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Livestoc…", true, ["- rev. 200…"]⟩,
  ⟨"344", "Roads (A…", true, ["- rev. SI …"]⟩,
  ⟨"345", "Roads (T…", true, []⟩,
  ⟨"346", "Roads (T…", true, []⟩,
  ⟨"347", "Roads (T…", true, []⟩,
  ⟨"348", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Home Pur…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

