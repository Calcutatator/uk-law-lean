import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Brucello…", false, []⟩,
  ⟨"316", "Taxi Ope…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …"]⟩,
  ⟨"317", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"318", "Rehabili…", false, []⟩,
  ⟨"319", "Safeguar…", false, []⟩,
  ⟨"32", "Control …", false, []⟩,
  ⟨"320", "Safeguar…", false, []⟩,
  ⟨"321", "Police A…", false, []⟩,
  ⟨"322", "Safeguar…", false, []⟩,
  ⟨"323", "Safeguar…", false, []⟩,
  ⟨"324", "Safeguar…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 17 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 5 a…"]⟩,
  ⟨"325", "Sexual O…", true, ["- rev. 201…"]⟩,
  ⟨"326", "Prohibit…", false, ["Art. 4 a…"]⟩,
  ⟨"327", "On-Stree…", false, []⟩,
  ⟨"328", "Goods Ve…", false, []⟩,
  ⟨"329", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"33", "High Hed…", false, []⟩,
  ⟨"330", "Safeguar…", false, []⟩,
  ⟨"331", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"332", "Employer…", false, ["Reg. 2 a…"]⟩,
  ⟨"333", "Off-Stre…", true, ["- rev. 201…"]⟩,
  ⟨"334", "Assembly…", false, []⟩,
  ⟨"335", "Alien an…", false, ["Reg. 4 a…", "Reg. 6 a…", "Reg. 12 …", "Reg. 25 …"]⟩,
  ⟨"336", "Foyle an…", false, []⟩,
  ⟨"337", "Road Tra…", false, []⟩,
  ⟨"338", "Safeguar…", false, []⟩,
  ⟨"339", "Trunk Ro…", false, []⟩,
  ⟨"34", "Controls…", false, []⟩,
  ⟨"340", "Private …", false, []⟩,
  ⟨"341", "Tobacco …", false, []⟩,
  ⟨"342", "Cycle Ro…", false, []⟩,
  ⟨"343", "Waiting …", false, ["Art. 1 a…", "Art. 3 a…", "Sch. sub…"]⟩,
  ⟨"344", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"345", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"346", "Parking …", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"347", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"348", "On-Stree…", false, []⟩,
  ⟨"349", "Mental H…", false, []⟩,
  ⟨"35", "Environm…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"350", "Waiting …", false, ["Art. 3 a…", "Sch. am.…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

