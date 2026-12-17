import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "European…", false, []⟩,
  ⟨"316", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"317", "Work and…", false, []⟩,
  ⟨"318", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"319", "Roads (S…", false, ["Sch. 2 a…"]⟩,
  ⟨"32", "Local Go…", false, ["Regs. ap…", "Regs. re…", "Regs. co…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Regs. 8 …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 14A…", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 39 …", "Reg. 40 …", "Sch. 1 i…"]⟩,
  ⟨"320", "Pharmace…", false, []⟩,
  ⟨"321", "Agricult…", true, ["- rev. 201…"]⟩,
  ⟨"322", "Taxis (C…", false, []⟩,
  ⟨"323", "Products…", false, []⟩,
  ⟨"324", "Charitie…", false, []⟩,
  ⟨"325", "Register…", false, []⟩,
  ⟨"326", "Zoonoses…", true, ["- rev. 201…"]⟩,
  ⟨"327", "Social S…", false, []⟩,
  ⟨"328", "Housing …", true, ["- rev. 201…"]⟩,
  ⟨"329", "Travelli…", false, []⟩,
  ⟨"33", "Local Go…", false, ["Regs. re…", "Regs. co…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 i…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Regs. 20…", "Reg. 20A…", "Reg. 20B…", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 33A…", "Reg. 34 …", "Reg. 35 …", "Reg. 41 …", "Reg. 42 …", "Reg. 45A…", "Reg. 45B…", "Reg. 45C…", "Reg. 47A…", "Reg. 54 …", "Reg. 59 …", "Reg. 64A…", "Reg. 70 …", "Reg. 71A…", "Reg. 72 …", "Reg. 76 …", "Reg. 81 …", "Reg. 92 …", "Regs. 77…", "Reg. 79 …", "Reg. 91 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 4 i…", "Pt. 10 a…"]⟩,
  ⟨"330", "Rathgael…", false, []⟩,
  ⟨"331", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"332", "Medicine…", false, []⟩,
  ⟨"333", "Medicine…", false, []⟩,
  ⟨"334", "Medicine…", false, []⟩,
  ⟨"335", "Salaries…", true, ["- rev. 201…"]⟩,
  ⟨"336", "Motor Ve…", false, []⟩,
  ⟨"337", "Police a…", false, []⟩,
  ⟨"338", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"339", "Rate Rel…", false, []⟩,
  ⟨"34", "Local Go…", false, ["rev. wit…"]⟩,
  ⟨"340", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"341", "Social S…", false, []⟩,
  ⟨"342", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"343", "Public S…", false, []⟩,
  ⟨"344", "Motor Ve…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Rules of…", false, []⟩,
  ⟨"346", "Safeguar…", false, ["Art. 2 a…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Sch. am.…"]⟩,
  ⟨"347", "Transmis…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Feed (Sp…", true, ["- rev. 201…"]⟩,
  ⟨"349", "Rate Rel…", false, []⟩,
  ⟨"35", "Energy (…", false, []⟩,
  ⟨"350", "Parking …", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

