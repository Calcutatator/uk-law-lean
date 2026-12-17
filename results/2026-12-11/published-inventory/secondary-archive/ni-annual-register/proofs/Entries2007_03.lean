import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Avian In…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 24 …", "Sch. am.…"]⟩,
  ⟨"208", "Avian In…", false, ["Reg. 2 a…", "Reg. 13 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"209", "Poultry …", false, ["Art. 23 …"]⟩,
  ⟨"21", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"210", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"211", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"212", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"213", "Seymour …", false, []⟩,
  ⟨"214", "Police (…", false, []⟩,
  ⟨"215", "New Fire…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 4A …", "Arts. 4B…", "Art. 5A …", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 9 a…", "Art. 11 …", "Art. 11A…", "Art. 11B…", "Art. 12 …", "Art. 12A…", "Art. 13 …", "Art. 14 …", "Art. 15 …", "Art. 16 …", "Arts, 17…", "Art. 17 …", "Art. 17A…", "Art. 17B…", "Art. 17C…", "Art. 18 …", "Art. 19 …", "Art. 21 …", "Art. 23 …", "Art. 24 …", "Art. 25 …", "Art. 26 …", "Art. 27 …", "Art. 28 …", "Art. 35 …", "Art. 35A…", "Art. 35B…", "Art. 36 …", "Art. 37 …", "Art. 39 …", "Art. 41 …", "Art. 41A…", "Art. 43 …", "Art. 44 …", "Art. 46 …", "Art. 48 …", "Art. 53 …", "Art. 54 …", "Art. 55 …", "Art. 56 …", "Art. 56A…", "Art. 57 …", "Art. 57A…", "Art. 58 …", "Art. 59 …", "Art. 60 …", "Art. 61 …", "Art. 62 …", "Art. 63 …", "Art. 64 …", "Art. 65 …", "Art. 65A…", "Art. 65B…", "Art. 66 …", "Arts. 66…", "Art. 66A…", "Art. 66B…", "Art. 66C…", "Art. 66D…", "Art. 67 …", "Art. 68 …", "Art. 69 …", "Art. 70 …", "Art. 71 …", "Art. 72 …", "Art. 74 …", "Art. 76 …", "Art. 78 …", "Art. 79 …", "Art. 80 …", "Art. 81A…", "Art. 81 …", "Art. 84A…", "Art. 84B…", "Art. 84C…", "Art. 84D…", "Art. 86 …", "Art. 87 …", "Art. 97 …", "Art. 100…", "Art. 101…", "Art. 103…", "Sch. ZA …", "Sch. A1 …", "Sch. AB1…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2A …"]⟩,
  ⟨"216", "Prohibit…", false, ["Sch. Am.…"]⟩,
  ⟨"217", "Anne Str…", false, []⟩,
  ⟨"218", "Creagh R…", false, []⟩,
  ⟨"219", "Social S…", false, []⟩,
  ⟨"22", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"220", "Health a…", false, []⟩,
  ⟨"221", "Adult Pl…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 35 …"]⟩,
  ⟨"222", "Regulati…", false, []⟩,
  ⟨"223", "Regulati…", false, []⟩,
  ⟨"224", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"225", "Employme…", false, []⟩,
  ⟨"226", "Communit…", false, []⟩,
  ⟨"227", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"228", "Prohibit…", false, []⟩,
  ⟨"229", "Little C…", false, []⟩,
  ⟨"23", "Environm…", true, ["- rev. 201…"]⟩,
  ⟨"230", "Road Rac…", true, []⟩,
  ⟨"231", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"232", "Roads (S…", false, ["Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"233", "Off-Stre…", false, []⟩,
  ⟨"234", "Day Care…", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 21 …", "Reg. 31 …", "Sch. 2 a…"]⟩,
  ⟨"235", "Domicili…", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 18 …", "Reg. 28 …", "Sch. 2 a…"]⟩,
  ⟨"236", "Resident…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 13 …", "Reg. 18 …", "Reg. 32 …"]⟩,
  ⟨"237", "Justice …", false, []⟩,
  ⟨"238", "Motor Ve…", false, []⟩,
  ⟨"239", "Road Veh…", false, []⟩,
  ⟨"24", "Recovery…", false, []⟩,
  ⟨"240", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"241", "On-Stree…", false, []⟩,
  ⟨"242", "Motorway…", true, ["- rev 2008…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

