import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"461", "Housing …", false, ["Modified…", "Pt. XI h…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 2B …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 7B …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 24A…", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 27A…", "Regs. 27…", "Reg. 29 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Regs. 46…", "Reg. 46 …", "Regs. 47…", "Reg. 48A…", "Regs. 48…", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …", "Reg. 54 …", "Reg. 55 …", "Reg. 56 …", "Reg. 57 …", "Reg. 57A…", "Reg. 57B…", "Reg. 58 …", "Reg. 58A…", "Reg. 59 …", "Reg. 60 …", "Reg. 61 …", "Reg. 62A…", "Reg. 62B…", "Reg. 62Z…", "Reg. 63 …", "Reg. 64 …", "Reg. 65 …", "Reg. 65A…", "Reg. 65B…", "Reg. 66 …", "Reg. 67 …", "Reg. 68 …", "Reg. 68A…", "Reg. 68B…", "Reg. 69 …", "Reg. 70 …", "Reg. 71 …", "Reg. 72 …", "Reg. 72A…", "Reg. 72B…", "Reg. 73 …", "Reg. 74 …", "Reg. 75 …", "Reg. 76 …", "Reg. 77 …", "Reg. 78 …", "Reg. 79 …", "Reg. 80 …", "Reg. 81 …", "Reg. 82 …", "Reg. 83 …", "Regs. 83…", "Reg. 86 …", "Reg. 87 …", "Reg. 88 …", "Reg. 90 …", "Reg. 91 …", "Reg. 93 …", "Reg. 94 …", "Reg. 95 …", "Reg. 96 …", "Reg. 96A…", "Reg. 97 …", "Reg. 98 …", "Reg. 99 …", "Reg. 100…", "Reg. 101…", "Reg. 102…", "Reg. 103…", "Reg 104 …", "Reg. 104…", "Reg. 105…", "Sch. A1 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 P…", "Schs. 1A…", "Sch. 1A …", "Sch. 1B …", "Sch. 1C …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 2 P…", "Sch. 2, …", "Sch. 2A …", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3 p…", "Sch. 3A …", "Sch. 4 a…", "Sch. 4 r…", "Sch. 4 m…", "Sch. 4A …", "Sch. 5 a…", "Sch. 5 r…", "Sch. 5 m…", "Sch. 5A …", "Sch. 5ZA…", "Sch. 5B …", "Sch. 6 a…", "Sch. 6 r…", "Sch. 6 P…", "Sch. 6 m…", "Sch. 7 r…"]⟩,
  ⟨"462", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"463", "Family C…", false, ["Reg. 2 a…", "Reg. 2 m…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 m…", "Reg. 4A …", "Reg. 5 r…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 14A…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 20A…", "Reg. 20Z…", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 31 …", "Reg. 34 …", "Reg. 34A…", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 42A…", "Reg. 42Z…", "Reg. 43 …", "Reg. 43A…", "Reg. 46 …", "Reg. 46A…", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Reg. 49A…", "Reg. 49Z…", "Reg. 50 …", "Reg. 51 …", "Reg. 51A…", "Reg. 52 …", "Reg. 63 …", "Pt. VII …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3 m…", "Sch. 4 a…", "Sch. 4 m…", "Sch. 4, …"]⟩,
  ⟨"464", "Family C…", false, ["Regs. 6,…"]⟩,
  ⟨"465", "Social S…", false, ["Reg. app…", "Am. - 19…", "Mod. - 1…", "Appl. wi…", "Regs. ap…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4A …", "Reg. 4B …", "Regs. 4C…", "Reg. 4C …", "Reg. 4E …", "Reg. 4F …", "Reg. 4G …", "Reg. 4ZC…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 6A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 8A …", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Regs. 13…", "Reg. 13A…", "Reg. 13C…", "Reg. 13D…", "Reg. 15 …", "Reg. 15A…", "Reg. 15B…", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 20A…", "Reg. 21 …", "Reg. 21A…", "Reg. 21Z…", "Reg. 22 …", "Reg. 22A…", "Reg. 22C…", "Reg. 22D…", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 26A…", "Reg. 26B…", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 30A…", "Reg. 31 …", "Reg. 32A…", "Reg. 32Z…", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 34A…", "Reg. 34Z…", "Regs. 34…", "Reg. 34B…", "Reg. 35 …", "Reg. 35A…", "Reg. 36 …", "Regs. 36…", "Reg. 36A…", "Reg. 37 …", "Regs. 38…", "Regs. 41…", "Reg. 42 …", "Reg. 43 …", "Reg. 43A…", "Regs. 43…", "Reg. 46 …", "Reg. 48 …", "Pt. V he…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 P…", "Sch. 2 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 r…", "Sch. 6 a…", "Sch. 6 r…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 8 a…", "Sch. 8A …", "Sch. 8B …", "Sch. 8C …", "Sch. 8D …", "Pt. VI h…"]⟩,
  ⟨"466", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"467", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"468", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"469", "Medicine…", false, []⟩,
  ⟨"47", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"470", "Medicine…", false, []⟩,
  ⟨"471", "Colourin…", true, ["- rev. 199…"]⟩,
  ⟨"472", "Trunk Ro…", false, []⟩,
  ⟨"473", "Nurses, …", false, []⟩,
  ⟨"48", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"49", "Off - St…", true, ["- rev. 199…"]⟩,
  ⟨"5", "Suppleme…", false, []⟩,
  ⟨"50", "Armagh D…", true, []⟩,
  ⟨"51", "Ballymen…", true, []⟩,
  ⟨"52", "Banbridg…", true, []⟩,
  ⟨"53", "Carrickf…", true, []⟩,
  ⟨"54", "Castlere…", true, []⟩,
  ⟨"55", "Cookstow…", true, []⟩,
  ⟨"56", "Craigavo…", true, []⟩,
  ⟨"57", "Dunganno…", true, []⟩,
  ⟨"58", "Larne Bo…", true, []⟩,
  ⟨"59", "Limavady…", true, []⟩,
  ⟨"6", "Betting,…", false, []⟩,
  ⟨"60", "Newtowna…", true, []⟩,
  ⟨"61", "Social S…", false, []⟩,
  ⟨"62", "Off - St…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Agricult…", false, []⟩,
  ⟨"64", "Milk (Pa…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Condense…", true, ["- rev. 200…"]⟩,
  ⟨"66", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"67", "Misuse o…", false, []⟩,
  ⟨"68", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"69", "Sea Fish…", false, []⟩,
  ⟨"7", "Gaming (…", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"70", "Pensions…", false, []⟩,
  ⟨"71", "Ballycra…", false, []⟩,
  ⟨"72", "Beechmou…", false, []⟩,
  ⟨"73", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"75", "Rates, (…", false, []⟩,
  ⟨"76", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"77", "Housing …", false, []⟩,
  ⟨"78", "Agricult…", false, []⟩,
  ⟨"79", "Statutor…", false, []⟩,
  ⟨"8", "Gaming, …", true, ["- rev. 200…"]⟩,
  ⟨"80", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Social S…", false, []⟩,
  ⟨"82", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Potatoes…", false, []⟩,
  ⟨"84", "Potatoes…", false, []⟩,
  ⟨"85", "Suckler …", true, ["- rev. 200…"]⟩,
  ⟨"86", "Teachers…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["461", "462", "463", "464", "465", "466", "467", "468", "47", "473", "48", "49", "5", "6", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
