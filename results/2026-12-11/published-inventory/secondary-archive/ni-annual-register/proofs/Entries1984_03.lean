import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Road Rac…", true, []⟩,
  ⟨"208", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"209", "Local Go…", false, []⟩,
  ⟨"21", "Derryclo…", false, []⟩,
  ⟨"210", "Medicine…", false, []⟩,
  ⟨"211", "Mullagha…", false, []⟩,
  ⟨"212", "Water (T…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Spelga D…", false, []⟩,
  ⟨"214", "Killyfad…", false, []⟩,
  ⟨"215", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"216", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"217", "Alcrossa…", false, []⟩,
  ⟨"218", "Altnahin…", false, []⟩,
  ⟨"219", "Bellaghy…", false, []⟩,
  ⟨"22", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Roads (T…", false, []⟩,
  ⟨"221", "Road Rac…", true, []⟩,
  ⟨"222", "Road Rac…", true, []⟩,
  ⟨"223", "Commissi…", false, ["- rev. wit…"]⟩,
  ⟨"224", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"225", "Magistra…", false, ["Pt. III …", "Pt. VII,…", "Pt. VII …", "Rule 2 a…", "Rule 2 r…", "Rule 5 s…", "Rule 8 a…", "Rule 9 a…", "Rule 10 …", "Rule 11 …", "Rule 12 …", "Rules 12…", "Rule 12A…", "Rule 12B…", "Rule 12C…", "Rule 12E…", "Rule 13 …", "Rule 13A…", "Rule 13B…", "Rule 13C…", "Rule 14 …", "Rule 15 …", "Rule 16 …", "Rule 19 …", "Rules 20…", "Rule 23 …", "Rule 24 …", "Rule 25A…", "Rule 25 …", "Rule 28 …", "Rule 30 …", "Rule 31 …", "Rule 32 …", "Rule 33 …", "Rule 34 …", "Rule 35 …", "Rule 41 …", "Rule 42 …", "Rule 42A…", "Rule 43 …", "Rule 44 …", "Rule 45 …", "Rule 47 …", "Rule 48 …", "Rules 52…", "Rule 52D…", "Rule 52E…", "Rule 52F…", "Rule 52J…", "Rule 52L…", "Rule 52M…", "Rule 52N…", "Rule 54 …", "Rule 56 …", "Rule 59 …", "Rules 62…", "Rule 63A…", "Rule 65 …", "Rule 97A…", "Rule 101…", "Rule 105…", "Rules 10…", "Rule 106…", "Rule 109…", "Rule 111…", "Rule 118…", "Rule 124…", "Rule 125…", "Rule 126…", "Rule 127…", "Rule 130…", "Rule 143…", "Rule 147…", "Rule 149…", "Rules 14…", "Rule 150…", "Rule 152…", "Rule 153…", "Rule 155…", "Rules 15…", "Rule 159…", "Rule 161…", "Rule 165…", "Rules 16…", "Rules 17…", "Rule 174…", "Sch. 1 a…", "Sch. 1 P…", "Sch. 1 F…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"226", "Child Be…", false, []⟩,
  ⟨"227", "Friendly…", false, []⟩,
  ⟨"228", "Scotland…", false, []⟩,
  ⟨"229", "Hamill S…", false, []⟩,
  ⟨"23", "Bryansfo…", false, []⟩,
  ⟨"230", "Friendly…", false, []⟩,
  ⟨"231", "Industri…", false, []⟩,
  ⟨"232", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"233", "Level Cr…", false, []⟩,
  ⟨"234", "Road Rac…", true, []⟩,
  ⟨"235", "Road Rac…", true, []⟩,
  ⟨"236", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"237", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"239", "Restrict…", false, []⟩,
  ⟨"24", "Inverary…", false, []⟩,
  ⟨"240", "Medicine…", false, []⟩,
  ⟨"241", "Clandebo…", false, []⟩,
  ⟨"242", "Malton G…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

