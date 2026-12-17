import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"182", "Bovine A…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Slaughte…", false, []⟩,
  ⟨"184", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"185", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"186", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Pharmace…", false, []⟩,
  ⟨"188", "Social S…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"189", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"19", "County C…", false, []⟩,
  ⟨"190", "Students…", false, ["- rev. wit…"]⟩,
  ⟨"191", "Downshir…", false, []⟩,
  ⟨"192", "Road Rac…", true, []⟩,
  ⟨"193", "Temporar…", true, []⟩,
  ⟨"194", "Road Rac…", true, []⟩,
  ⟨"195", "Route B7…", false, []⟩,
  ⟨"196", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"197", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Jobseeke…", false, ["Regs. ap…", "Regs. mo…", "Appl. wi…", "Pt. IA i…", "Pt. III …", "Pt. IIX …", "Pt. IXA …", "Pt. X re…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3A …", "Reg. 3C …", "Reg. 3D …", "Reg. 3E …", "Reg. 3F …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 14A…", "Reg. 15 …", "Reg. 17 …", "Reg. 17A…", "Reg. 17B…", "Reg. 18 …", "Reg. 18A…", "Reg. 19 …", "Reg. 21A…", "Reg. 21B…", "Reg. 23 …", "Reg. 23A…", "Reg. 24 …", "Reg. 24A…", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 27A…", "Reg. 27B…", "Reg. 28 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 45B…", "Reg. 46 …", "Reg. 47 …", "Reg. 47A…", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …", "Reg. 54 …", "Reg. 55 …", "Reg. 55A…", "Reg. 55Z…", "Reg. 57 …", "Reg. 58 …", "Reg. 60 …", "Reg. 61 …", "Reg. 62 …", "Reg. 63 …", "Reg. 64 …", "Reg. 65 …", "Reg. 65A…", "Reg. 66 …", "Reg. 67 …", "Reg. 68 …", "Reg. 69 …", "Reg. 69A…", "Reg. 69B…", "Reg. 70 …", "Reg. 70A…", "Reg. 71 …", "Reg. 72 …", "Reg. 73 …", "Reg. 73A…", "Reg. 74 …", "Reg. 74A…", "Reg. 74B…", "Reg. 75 …", "Reg. 76 …", "Reg. 77 …", "Reg. 78 …", "Reg. 79 …", "Reg. 80 …", "Reg. 81 …", "Reg. 82 …", "Reg. 83 …", "Reg. 84 …", "Reg. 85 …", "Reg. 85A…", "Reg. 86 …", "Reg. 86A…", "Reg. 86B…", "Reg. 86C…", "Reg. 86D…", "Reg. 87 …", "Reg. 87A…", "Reg. 88 …", "Reg. 88A…", "Reg. 88Z…", "Reg. 89 …", "Reg. 90 …", "Reg. 93 …", "Reg. 94 …", "Reg. 95 …", "Reg. 96 …", "Reg. 97 …", "Reg. 98 …", "Reg. 99 …", "Reg. 100…", "Reg. 101…", "Reg. 102…", "Regs. 10…", "Reg. 103…", "Reg. 104…", "Reg. 105…", "Reg. 106…", "Reg. 107…", "Reg. 109…", "Reg. 110…", "Reg. 111…", "Reg. 113…", "Reg. 114…", "Reg. 115…", "Reg. 116…", "Reg. 117…", "Reg. 118…", "Reg. 119…", "Reg. 120…", "Reg. 121…", "Reg. 122…", "Reg. 123…", "Reg. 124…", "Reg. 125…", "Regs. 12…", "Reg. 128…", "Reg. 129…", "Reg. 130…", "Reg. 131…", "Reg. 134…", "Reg. 135…", "Reg. 136…", "Reg. 137…", "Reg. 138…", "Reg. 139…", "Reg. 140…", "Reg. 141…", "Reg. 142…", "Reg. 144…", "Reg. 145…", "Reg. 146…", "Reg. 147…", "Reg. 148…", "Reg. 149…", "Reg. 150…", "Reg. 151…", "Reg. 152…", "Reg. 153…", "Reg. 155…", "Reg. 159…", "Reg. 161…", "Reg. 163…", "Reg. 166…", "Reg. 167…", "Reg. 168…", "Reg. 170…", "Sch. A1 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 m…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3A …", "Sch. 4 a…", "Sch. 4 m…", "Sch. 4 r…", "Sch. 4A …", "Sch. 5 a…", "Sch. 5 r…", "Sch. 5A …", "Sch. 6 a…", "Sch. 6 r…", "Sch. 6 m…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 7 m…", "Sch. 8 a…"]⟩,
  ⟨"199", "Income S…", false, ["Reg. 18 …", "Reg. 24 …", "Reg. 26 …", "Reg. 30 …", "Reg. 32 …", "Sch. 1 r…"]⟩,
  ⟨"2", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"20", "Homefirs…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Jobseeke…", true, ["- rev. 199…"]⟩,
  ⟨"201", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"202", "Social S…", false, ["Appl. wi…", "Reg. 6 r…", "Reg. 2 a…"]⟩,
  ⟨"203", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"204", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"205", "Legal Ad…", false, []⟩,
  ⟨"206", "Statutor…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"207", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"209", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Health a…", false, []⟩,
  ⟨"210", "Compulso…", false, ["Art. 2 a…"]⟩,
  ⟨"211", "Interest…", false, []⟩,
  ⟨"212", "Rules of…", false, []⟩,
  ⟨"213", "Countrys…", false, ["Reg. 2 a…", "Reg. 5 a…", "Regs. 6,…", "Reg. 10 …", "Regs. 10…"]⟩,
  ⟨"214", "Certific…", true, ["- rev. 199…"]⟩,
  ⟨"215", "Roads (S…", false, ["Sch. 1, …"]⟩,
  ⟨"216", "Gas (199…", false, []⟩,
  ⟨"217", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"218", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"219", "Disabili…", false, []⟩,
  ⟨"22", "Litter (…", false, []⟩,
  ⟨"220", "Sperrin …", false, []⟩,
  ⟨"221", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
