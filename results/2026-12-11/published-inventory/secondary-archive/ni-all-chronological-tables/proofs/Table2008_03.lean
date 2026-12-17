import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"253", "Magistra…", false, []⟩,
  ⟨"254", "Students…", false, []⟩,
  ⟨"255", "Educatio…", false, []⟩,
  ⟨"256", "Health a…", false, ["Regs. mo…", "Regs. ap…", "Pt. 2 am…", "Pt. 3 am…", "Pt. 4 ex…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 17A…", "Reg. 20 …", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …", "Reg. 54 …", "Reg. 55 …", "Reg. 56 …", "Reg. 57 …", "Reg. 58 …", "Reg. 59 …", "Reg. 60 …", "Reg. 61 …", "Reg. 62 …", "Reg. 65 …", "Reg. 66 …", "Reg. 67 …", "Reg. 68 …", "Reg. 69 …", "Reg. 70 …", "Reg. 71 …", "Reg. 72 …", "Reg. 73 …", "Reg. 75 …", "Reg. 76 …", "Reg. 77 …", "Reg. 78 …", "Reg. 79 …", "Reg. 81 …", "Reg. 83 …", "Reg. 84 …", "Reg. 85 …", "Reg. 86A…", "Reg. 86 …", "Reg. 87 …", "Reg. 89 …", "Reg. 91 …", "Reg. 92 …", "Reg. 93 …", "Reg. 94 …", "Reg. 96 …", "Reg. 97 …", "Reg. 98 …", "Reg. 99 …", "Reg. 100…", "Reg. 101…", "Reg. 102…", "Reg. 103…", "Reg. 104…", "Reg. 105…", "Reg. 106…", "Reg. 107…", "Reg. 108…", "Reg. 109…", "Reg. 111…", "Reg. 113…", "Reg. 115…", "Reg. 116…", "Reg. 118…", "Reg. 119…", "Reg. 120…", "Reg. 121…", "Reg. 125…", "Reg. 128…", "Reg. 130…", "Reg. 131…", "Reg. 132…", "Reg. 135…", "Reg. 136…", "Reg. 137…", "Reg. 138…", "Reg. 139…", "Reg. 140…", "Reg. 141…", "Reg. 142…", "Reg. 143…", "Reg. 144…", "Reg. 147…", "Reg. 148…", "Reg. 149…", "Reg. 152…", "Reg. 153…", "Reg. 154…", "Reg. 155…", "Reg. 156…", "Reg. 157…", "Reg. 160…", "Reg. 161…", "Reg. 162…", "Reg. 163…", "Reg. 164…", "Reg. 165…", "Reg. 166…", "Regs. 16…", "Reg. 167…", "Reg. 168…", "Reg. 171…", "Reg. 172…", "Reg. 173…", "Reg. 174…", "Regs 174…", "Reg. 175…", "Reg. 176…", "Reg. 177…", "Reg. 178…", "Reg. 179…", "Reg. 180…", "Reg. 181…", "Reg. 182…", "Reg. 183…", "Reg. 184…", "Reg. 185…", "Reg. 186…", "Reg. 187…", "Reg. 188…", "Reg. 189…", "Reg. 192…", "Reg. 193…", "Reg. 194…", "Reg. 195…", "Reg. 196…", "Reg. 197…", "Reg. 198…", "Reg. 199…", "Reg. 200…", "Reg. 202…", "Reg. 203…", "Reg. 204…", "Reg. 205…", "Reg. 206…", "Reg. 208…", "Reg. 210…", "Reg. 211…", "Reg. 212…", "Reg. 213…", "Reg. 214…", "Reg. 216…", "Reg. 218…", "Reg. 219…", "Reg. 220…", "Reg. 221…", "Reg. 223…", "Reg. 224…", "Reg. 225…", "Reg. 226…", "Reg. 227…", "Reg. 228…", "Reg. 229…", "Reg. 230…", "Reg. 231…", "Reg. 232…", "Reg. 233…", "Reg. 234…", "Reg. 235…", "Reg. 236…", "Reg. 238…", "Reg. 239…", "Reg. 240…", "Reg. 241…", "Reg. 242…", "Reg. 244…", "Reg. 249…", "Reg. 252…", "Reg. 254…", "Reg. 255…", "Reg. 256…", "Reg. 259…", "Reg. 260…", "Reg. 262…", "Reg. 263…", "Reg. 264…", "Reg. 265…", "Reg. 269…", "Reg. 270…", "Reg. 272…", "Reg. 273…", "Reg. 275…", "Reg. 276…", "Sch. 2 a…"]⟩,
  ⟨"257", "Taxis (E…", false, []⟩,
  ⟨"258", "Social S…", false, []⟩,
  ⟨"259", "Family P…", false, []⟩,
  ⟨"26", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"260", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"261", "Insolven…", false, []⟩,
  ⟨"262", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"263", "Control …", false, ["Sch. am.…"]⟩,
  ⟨"264", "Companie…", false, ["Order re…"]⟩,
  ⟨"265", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"266", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"267", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"268", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"269", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"27", "Easterme…", false, []⟩,
  ⟨"270", "Little K…", false, []⟩,
  ⟨"271", "Plastic …", false, ["Regs. 2 …"]⟩,
  ⟨"272", "Diseases…", false, ["Art. 4 a…", "Art. 7 a…"]⟩,
  ⟨"273", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"274", "Prohibit…", false, []⟩,
  ⟨"275", "Bluetong…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 10 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20A…"]⟩,
  ⟨"276", "Welfare …", false, []⟩,
  ⟨"277", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"278", "Environm…", false, []⟩,
  ⟨"279", "Upper Ga…", false, []⟩,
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
  ⟨"300", "Foyle Ar…", false, ["Sch. sub…"]⟩
]
private def catalogueNumbers : List String := ["253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "271", "272", "275", "276", "277", "278", "280", "281", "282", "283", "285", "286", "287", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "300"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
