import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"497", "Occupati…", false, []⟩,
  ⟨"498", "Level Cr…", false, []⟩,
  ⟨"499", "Companie…", false, []⟩,
  ⟨"5", "Meat Ins…", false, []⟩,
  ⟨"50", "Water Re…", true, ["- rev. 200…"]⟩,
  ⟨"500", "Companie…", false, []⟩,
  ⟨"501", "Disabili…", false, []⟩,
  ⟨"502", "Medicine…", false, []⟩,
  ⟨"503", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"504", "Roads (S…", false, ["Art. 2 r…"]⟩,
  ⟨"505", "Criminal…", false, []⟩,
  ⟨"506", "Health a…", false, ["Regs. 2,…", "Regs. 9 …"]⟩,
  ⟨"507", "Main Ave…", false, []⟩,
  ⟨"508", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"509", "Dangerou…", false, ["Mod. - 1…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 24 …", "Reg. 25 …", "Reg. 29 …", "Regs. 34…", "Sch. 1 a…", "Sch. 3 a…", "Sch. 6 a…"]⟩,
  ⟨"51", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"510", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"511", "Medicine…", false, []⟩,
  ⟨"512", "Bingham …", false, []⟩,
  ⟨"513", "Dunlady …", false, []⟩,
  ⟨"514", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"515", "Dealing …", false, []⟩,
  ⟨"516", "Classifi…", true, ["- rev. 201…"]⟩,
  ⟨"517", "Church S…", false, []⟩,
  ⟨"518", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"519", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"52", "Insider …", false, []⟩,
  ⟨"520", "Income-R…", false, ["Reg. 1 a…", "Reg. 3 r…"]⟩,
  ⟨"521", "Temporar…", true, []⟩,
  ⟨"522", "Feeding …", true, ["- rev 1992…"]⟩,
  ⟨"523", "Health a…", true, ["- rev 1992…"]⟩,
  ⟨"524", "Compulso…", true, ["- rev. 199…"]⟩,
  ⟨"525", "Interest…", true, ["- rev 1992…"]⟩,
  ⟨"526", "Marking …", true, ["- rev. 199…"]⟩,
  ⟨"527", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"528", "Social S…", false, []⟩,
  ⟨"529", "Queen St…", false, []⟩,
  ⟨"53", "Industri…", false, []⟩,
  ⟨"530", "Level Cr…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

