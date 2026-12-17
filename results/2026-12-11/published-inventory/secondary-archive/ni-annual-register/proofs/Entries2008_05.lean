import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Waiting …", false, []⟩,
  ⟨"280", "Employme…", false, ["Regs. ap…", "Regs. mo…", "Pt. 3 in…", "Pt. 10 C…", "Pt. 13 r…", "Reg. 1 r…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 26 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 32A…", "Reg. 34 …", "Reg. 35 …", "Reg. 35A…", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 40 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …", "Reg. 54 …", "Reg. 55Z…", "Reg. 56 …", "Reg. 57 …", "Reg. 58 …", "Reg. 61 …", "Reg. 62 …", "Reg. 63 …", "Reg. 64 …", "Regs. 64…", "Reg. 64D…", "Reg. 67 …", "Reg. 68 …", "Reg. 69 …", "Reg. 70 …", "Reg. 72A…", "Reg. 76 …", "Reg. 82 …", "Reg. 82A…", "Reg. 85 …", "Reg. 86 …", "Reg. 91 …", "Reg. 92 …", "Reg. 93 …", "Reg. 94 …", "Reg. 95 …", "Reg. 99 …", "Reg. 103…", "Reg. 104…", "Reg. 106…", "Reg. 107…", "Reg. 108…", "Reg. 109…", "Reg. 112…", "Reg. 115…", "Reg. 118…", "Reg. 119…", "Reg. 120…", "Reg. 123…", "Reg. 124…", "Reg. 125…", "Reg. 126…", "Reg. 127…", "Reg. 128…", "Reg. 129…", "Reg. 130…", "Reg. 131…", "Reg. 132…", "Reg. 137…", "Reg. 141…", "Reg. 144…", "Reg. 145…", "Reg. 146…", "Reg. 147…", "Reg. 148…", "Reg. 149…", "Reg. 150…", "Reg. 153…", "Reg. 154…", "Reg. 155…", "Reg. 156…", "Reg. 157…", "Reg. 158…", "Reg. 160…", "Reg. 161…", "Reg. 163…", "Reg. 165…", "Reg. 167…", "Reg. 168…", "Sch. 2 a…", "Sch. 2 s…", "Sch. 3 a…", "Sch. 3 s…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 r…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 8 a…", "Sch. 9 a…"]⟩,
  ⟨"281", "Penaltie…", false, []⟩,
  ⟨"282", "Smoke Co…", true, ["- rev. 200…"]⟩,
  ⟨"283", "Employme…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"284", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"285", "Housing …", false, ["Reg. 7 r…"]⟩,
  ⟨"286", "Employme…", false, ["Reg. 8 r…", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Regs. 17…", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Regs. 26…", "Reg. 29 …", "Reg. 30 …", "Reg. 34 …", "Sch. 2 a…"]⟩,
  ⟨"287", "Guarante…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Sch. 2 r…", "Schs. 2 …"]⟩,
  ⟨"288", "Road Rac…", true, []⟩,
  ⟨"289", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Motor Ve…", false, []⟩,
  ⟨"290", "Social S…", false, []⟩,
  ⟨"291", "Child Ma…", false, []⟩,
  ⟨"292", "Travelli…", false, []⟩,
  ⟨"293", "Criminal…", false, []⟩,
  ⟨"294", "Industri…", false, []⟩,
  ⟨"295", "Farm Mod…", false, ["- rev. wit…"]⟩,
  ⟨"296", "Supply C…", false, ["- rev. wit…"]⟩,
  ⟨"297", "Vocation…", false, ["- rev. wit…"]⟩,
  ⟨"298", "Foyle Ar…", false, ["Reg. 2 a…", "Reg. 6 a…"]⟩,
  ⟨"299", "Foyle Ar…", false, []⟩,
  ⟨"3", "Energy O…", false, ["Reg. 5 a…"]⟩,
  ⟨"30", "Loading …", false, []⟩,
  ⟨"300", "Foyle Ar…", false, ["Sch. sub…"]⟩,
  ⟨"301", "Foyle Ar…", false, []⟩,
  ⟨"302", "Foyle Ar…", false, []⟩,
  ⟨"303", "Pension …", false, []⟩,
  ⟨"304", "Inshore …", false, []⟩,
  ⟨"305", "Pensions…", false, []⟩,
  ⟨"306", "Children…", false, []⟩,
  ⟨"307", "Smoke-fr…", false, []⟩,
  ⟨"308", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"309", "Parking …", false, ["Art. 1 a…", "Art. 4 s…", "Art. 5 a…", "Sch. sub…"]⟩,
  ⟨"31", "Roads (S…", false, []⟩,
  ⟨"310", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"311", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"312", "Loading …", false, []⟩,
  ⟨"313", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"314", "Police T…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

