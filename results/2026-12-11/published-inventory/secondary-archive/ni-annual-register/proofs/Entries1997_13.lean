import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"67", "Level Cr…", false, []⟩,
  ⟨"68", "Level Cr…", false, []⟩,
  ⟨"69", "Social S…", false, []⟩,
  ⟨"7", "Occupati…", false, []⟩,
  ⟨"70", "Rules of…", false, []⟩,
  ⟨"71", "Tribunal…", true, ["- rev. 200…"]⟩,
  ⟨"72", "Business…", false, []⟩,
  ⟨"73", "Lands Tr…", false, []⟩,
  ⟨"74", "Business…", false, []⟩,
  ⟨"75", "Licensin…", false, ["Sch. am.…"]⟩,
  ⟨"76", "Registra…", false, []⟩,
  ⟨"77", "Registra…", false, []⟩,
  ⟨"78", "Registra…", false, ["Sch. am.…"]⟩,
  ⟨"79", "Assistan…", false, ["- rev. wit…"]⟩,
  ⟨"8", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 i…", "Reg. 5 a…"]⟩,
  ⟨"80", "Rates (I…", false, []⟩,
  ⟨"81", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"82", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"83", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"84", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"85", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"86", "Prison a…", false, []⟩,
  ⟨"87", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"88", "Route U8…", false, []⟩,
  ⟨"89", "Conserva…", true, ["- rev. 200…"]⟩,
  ⟨"9", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"90", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"91", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"93", "Licensin…", false, []⟩,
  ⟨"94", "Occupati…", false, ["Pt. 2 am…", "Pt. 4 co…", "Pt. 5 ad…", "Pt. 6 am…", "Pt. 6 in…", "Ch. 2 ad…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 25A…", "Reg. 27 …", "Sch. ins…"]⟩,
  ⟨"95", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"96", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"97", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"98", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"99", "Occupati…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "66" "67" = .lt := by decide +kernel

