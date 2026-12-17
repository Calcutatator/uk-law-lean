import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"68", "Police S…", false, ["Sch. am.…"]⟩,
  ⟨"69", "Health a…", false, []⟩,
  ⟨"7", "Anti-Pol…", false, []⟩,
  ⟨"70", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"71", "Crown Co…", false, []⟩,
  ⟨"72", "Valuatio…", false, []⟩,
  ⟨"73", "Revaluat…", false, []⟩,
  ⟨"74", "General …", true, ["- rev. 200…"]⟩,
  ⟨"75", "Family P…", false, []⟩,
  ⟨"76", "Railways…", false, []⟩,
  ⟨"77", "Valuatio…", false, ["Arts. 2,…"]⟩,
  ⟨"78", "Rates (R…", false, []⟩,
  ⟨"79", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"8", "Road Veh…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"80", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"81", "Glasvey …", false, []⟩,
  ⟨"82", "Roads (S…", false, ["Sch. 2 r…", "Sch. 2 a…", "Sch. 3 r…"]⟩,
  ⟨"83", "Motor Ve…", false, []⟩,
  ⟨"84", "Child Su…", false, ["Regs. 2,…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 11 …"]⟩,
  ⟨"85", "Social S…", false, []⟩,
  ⟨"86", "Teachers…", false, []⟩,
  ⟨"87", "Infected…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"89", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"9", "Animal B…", false, []⟩,
  ⟨"90", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"91", "Child Su…", false, ["Reg. 2 r…"]⟩,
  ⟨"92", "Child Su…", false, []⟩,
  ⟨"93", "Valuatio…", true, ["- rev. 201…"]⟩,
  ⟨"94", "Legal Ad…", false, []⟩,
  ⟨"95", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"96", "Industri…", false, []⟩,
  ⟨"97", "Environm…", true, ["- rev. 201…"]⟩,
  ⟨"98", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"99", "Public S…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "67" "68" = .lt := by decide +kernel

