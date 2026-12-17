import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"76", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"78", "Income S…", false, []⟩,
  ⟨"79", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"8", "Thornwoo…", false, []⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Diseases…", false, ["Restrict…", "Sch. am.…"]⟩,
  ⟨"82", "Diseases…", false, []⟩,
  ⟨"83", "Health a…", false, []⟩,
  ⟨"84", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"85", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"86", "Judicial…", false, []⟩,
  ⟨"87", "Departme…", false, []⟩,
  ⟨"88", "Temporar…", true, []⟩,
  ⟨"89", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"9", "Marking …", false, []⟩,
  ⟨"90", "Pensions…", false, []⟩,
  ⟨"91", "Pensions…", false, []⟩,
  ⟨"92", "Income-R…", false, ["Reg. 2 -…"]⟩,
  ⟨"93", "Income-R…", false, ["Reg. 1 a…", "Regs. 3,…", "Regs. 7,…", "Regs. 10…"]⟩,
  ⟨"94", "Occupati…", false, ["- rev. 201…"]⟩,
  ⟨"95", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"96", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"98", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Child Su…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "75" "76" = .lt := by decide +kernel

