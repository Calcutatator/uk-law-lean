import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"242", "Malton G…", false, []⟩,
  ⟨"243", "Route DR…", false, []⟩,
  ⟨"244", "Child Be…", false, []⟩,
  ⟨"245", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Regs. 4 …", "Reg. 7A …", "Reg. 7B …", "Regs. 8,…", "Regs. 9 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Regs. 23…", "Reg. 31 …", "Reg. 32 …", "Part IV …"]⟩,
  ⟨"246", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"249", "Route B2…", false, []⟩,
  ⟨"25", "London S…", false, []⟩,
  ⟨"250", "Owenbeg …", false, []⟩,
  ⟨"251", "Road Rac…", true, []⟩,
  ⟨"252", "Level Cr…", false, []⟩,
  ⟨"253", "Criminal…", false, []⟩,
  ⟨"254", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"255", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"256", "Road Rac…", true, []⟩,
  ⟨"257", "Road Rac…", true, []⟩,
  ⟨"258", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"26", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"260", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"261", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"262", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"263", "Route A2…", false, []⟩,
  ⟨"264", "Ventry L…", false, []⟩,
  ⟨"265", "Route UR…", false, []⟩,
  ⟨"266", "Suppleme…", false, ["Reg. 3 r…"]⟩,
  ⟨"267", "Family I…", false, []⟩,
  ⟨"268", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"269", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"27", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"270", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"271", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Level Cr…", false, []⟩,
  ⟨"273", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"274", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Level Cr…", false, []⟩
]
private def catalogueNumbers : List String := ["216", "22", "223", "224", "225", "226", "227", "230", "231", "232", "233", "236", "237", "238", "244", "245", "246", "247", "248", "252", "253", "254", "255", "258", "259", "26", "260", "261", "262", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
