import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"70", "Pensions…", false, []⟩,
  ⟨"71", "Ballycra…", false, []⟩,
  ⟨"72", "Beechmou…", false, []⟩,
  ⟨"73", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"75", "Rates, (…", false, []⟩,
  ⟨"76", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"77", "Housing …", false, []⟩,
  ⟨"78", "Agricult…", false, []⟩,
  ⟨"79", "Statutor…", false, []⟩,
  ⟨"8", "Gaming, …", true, ["- rev. 200…"]⟩,
  ⟨"80", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Social S…", false, []⟩,
  ⟨"82", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Potatoes…", false, []⟩,
  ⟨"84", "Potatoes…", false, []⟩,
  ⟨"85", "Suckler …", true, ["- rev. 200…"]⟩,
  ⟨"86", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"87", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"88", "Route A2…", false, []⟩,
  ⟨"89", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"9", "Potatoes…", true, ["- rev. 198…"]⟩,
  ⟨"90", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Gassing …", false, []⟩,
  ⟨"92", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"93", "Route DR…", false, []⟩,
  ⟨"94", "Farm Str…", false, []⟩,
  ⟨"95", "Housing …", false, []⟩,
  ⟨"96", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"97", "Family I…", false, []⟩,
  ⟨"98", "Public U…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Statutor…", false, ["Reg. 2 a…", "Sch. am.…", "Sch. Pt.…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "7" "70" = .lt := by decide +kernel

