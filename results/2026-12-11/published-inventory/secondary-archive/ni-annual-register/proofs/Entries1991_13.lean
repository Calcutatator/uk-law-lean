import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"76", "Roads (S…", false, ["Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"77", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"78", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"8", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"80", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Welfare …", false, ["Reg. 2 r…"]⟩,
  ⟨"82", "Child Be…", false, []⟩,
  ⟨"83", "Child Be…", false, []⟩,
  ⟨"84", "Pensions…", false, []⟩,
  ⟨"85", "Elm Stre…", false, []⟩,
  ⟨"86", "Magistra…", false, ["Rules re…"]⟩,
  ⟨"87", "Statutor…", true, ["- rev 1994…"]⟩,
  ⟨"88", "Social S…", false, []⟩,
  ⟨"89", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"9", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"93", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"94", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Magistra…", false, []⟩,
  ⟨"97", "General …", true, ["- rev. 199…"]⟩,
  ⟨"98", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Motor Ve…", false, ["Reg. 3 a…", "Reg. 5 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "75" "76" = .lt := by decide +kernel

