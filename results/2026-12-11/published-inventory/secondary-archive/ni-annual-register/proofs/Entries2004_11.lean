import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Companie…", false, []⟩,
  ⟨"497", "Horse Pa…", true, ["- rev. 201…"]⟩,
  ⟨"498", "Farm Nut…", true, ["- rev. 200…"]⟩,
  ⟨"499", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Prescrip…", false, []⟩,
  ⟨"50", "Disabili…", false, []⟩,
  ⟨"500", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"501", "Police (…", false, []⟩,
  ⟨"502", "Justice …", false, []⟩,
  ⟨"503", "Medicine…", false, []⟩,
  ⟨"504", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"505", "General …", false, ["Reg. 2 a…", "Reg. 4 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …"]⟩,
  ⟨"506", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"507", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"508", "Blacks R…", false, []⟩,
  ⟨"509", "Marketin…", false, []⟩,
  ⟨"51", "Road Rac…", true, []⟩,
  ⟨"510", "Legal Ai…", false, []⟩,
  ⟨"511", "Prohibit…", false, []⟩,
  ⟨"512", "Common A…", false, []⟩,
  ⟨"513", "Lough Ne…", false, []⟩,
  ⟨"514", "Air Qual…", false, []⟩,
  ⟨"515", "Food wit…", true, ["- rev. 201…"]⟩,
  ⟨"516", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"517", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"518", "Recognit…", true, ["- rev. 201…"]⟩,
  ⟨"519", "Employme…", false, []⟩,
  ⟨"52", "Road Rac…", true, []⟩,
  ⟨"520", "Employme…", false, []⟩,
  ⟨"521", "Employme…", false, ["Reg. 4 a…", "Reg. 7 a…", "Reg. 14 …"]⟩,
  ⟨"522", "Foyle Ar…", false, []⟩,
  ⟨"523", "Game Pre…", false, []⟩,
  ⟨"524", "Energy (…", true, ["- rev. 200…"]⟩,
  ⟨"525", "Salmonel…", true, ["- rev. 200…"]⟩,
  ⟨"526", "County C…", false, []⟩,
  ⟨"527", "Magistra…", false, []⟩,
  ⟨"528", "Birch Pa…", false, []⟩,
  ⟨"529", "Medicine…", false, []⟩,
  ⟨"53", "Road Rac…", true, []⟩,
  ⟨"530", "Anti-soc…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

