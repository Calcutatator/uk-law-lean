import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"8", "Child Su…", false, ["Reg. 1 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 11 …"]⟩,
  ⟨"80", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"81", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Regs. 6,…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"82", "Further …", false, []⟩,
  ⟨"83", "Health S…", false, []⟩,
  ⟨"84", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"85", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Optical …", false, []⟩,
  ⟨"87", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"88", "Proceeds…", false, ["Sch. 1 a…", "Schs. 2,…", "Sch. 2 A…", "Sch. 3 A…"]⟩,
  ⟨"89", "Legal Ai…", false, []⟩,
  ⟨"9", "General …", true, ["- rev. 200…"]⟩,
  ⟨"90", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"93", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"94", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"95", "Pharmace…", false, []⟩,
  ⟨"96", "Further …", true, ["- rev. 200…"]⟩,
  ⟨"97", "New Line…", false, []⟩,
  ⟨"98", "Road Rac…", true, []⟩,
  ⟨"99", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "79" "8" = .lt := by decide +kernel

