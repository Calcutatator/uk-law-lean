import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"52", "Beet See…", true, ["- rev. 200…"]⟩,
  ⟨"53", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"54", "Fodder P…", true, ["- rev. 200…"]⟩,
  ⟨"55", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"56", "Vegetabl…", true, ["- rev. 200…"]⟩,
  ⟨"57", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"58", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"59", "Disabled…", false, []⟩,
  ⟨"6", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"60", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"61", "Assistan…", false, ["- rev. wit…"]⟩,
  ⟨"62", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"63", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"64", "Pensions…", false, []⟩,
  ⟨"65", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"66", "Bus Lane…", false, ["Art. 3 a…", "Art. 4 a…", "Sch. rev…"]⟩,
  ⟨"67", "Control …", false, []⟩,
  ⟨"68", "Welfare …", false, []⟩,
  ⟨"69", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"7", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"70", "Educatio…", false, []⟩,
  ⟨"71", "Social S…", false, ["Appl. wi…", "Excl. - …", "Reg. 1 a…", "Reg. 2 a…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 10 …", "Reg. 11 …", "Sch. am.…", "Sch. Pt.…", "Sch. 1 P…"]⟩,
  ⟨"72", "Food (An…", true, ["- rev. 200…"]⟩,
  ⟨"73", "Animal F…", true, ["- rev. 200…"]⟩,
  ⟨"74", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 5 r…", "Regs. 7 …"]⟩,
  ⟨"75", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"76", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"77", "Food Pro…", false, []⟩,
  ⟨"78", "Food Sta…", false, ["Reg. 6 r…", "Reg. 10 …", "Sch. 4 a…", "Sch. 8 a…", "Sch. 8 r…"]⟩,
  ⟨"79", "Legal Ai…", false, ["- rev with…"]⟩,
  ⟨"8", "Equal Op…", false, []⟩,
  ⟨"80", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"81", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"82", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"83", "Dairy Pr…", true, ["- rev. 200…"]⟩,
  ⟨"84", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"85", "Electric…", true, ["- rev. 201…"]⟩,
  ⟨"86", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"87", "Police (…", false, []⟩,
  ⟨"88", "One - Wa…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "51" "52" = .lt := by decide +kernel

