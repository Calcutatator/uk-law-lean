import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"28", "Police A…", false, []⟩,
  ⟨"280", "Health a…", false, []⟩,
  ⟨"281", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 12 …", "Sch. 1 a…"]⟩,
  ⟨"282", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"283", "Dogs (Li…", false, []⟩,
  ⟨"284", "Guarante…", false, []⟩,
  ⟨"285", "Products…", false, ["Reg. 2 a…"]⟩,
  ⟨"286", "Food Hyg…", false, []⟩,
  ⟨"287", "Fish Lab…", false, []⟩,
  ⟨"288", "Misuse o…", false, []⟩,
  ⟨"289", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"29", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"290", "Public S…", false, ["Pt. 6 am…", "Reg. 2 a…", "Reg. 2 s…", "Regs. 2A…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 13 …", "Reg. 16 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 32 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 54 …", "Reg. 59 …", "Reg. 72 …", "Reg. 73A…", "Reg. 74 …", "Reg. 76 …", "Reg. 80 …", "Reg. 82A…", "Reg. 87 …", "Reg. 88 …", "Reg. 89 …", "Reg. 96 …", "Reg. 100…", "Reg. 101…", "Reg. 103…", "Reg. 104…", "Reg. 105…", "Reg. 107…", "Reg. 180…", "Reg. 110…", "Reg. 120…", "Reg. 121…", "Reg. 128…", "Reg. 129…", "Reg. 130…", "Reg. 131…", "Reg. 134…", "Reg. 135…", "Reg. 136…", "Reg. 139…", "Reg. 140…", "Reg. 142…", "Reg. 147…", "Reg. 150…", "Reg. 153…", "Reg. 158…", "Reg. 161…", "Reg. 163…", "Reg. 164…", "Reg. 165…", "Reg. 167…", "Reg. 173…", "Reg. 174…", "Regs. 18…", "Reg. 183…", "Sch. 1 r…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 i…", "Sch. 3 a…", "Sch. 4 i…"]⟩,
  ⟨"291", "Common A…", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 5 a…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"292", "Local Go…", false, []⟩,
  ⟨"293", "Safeguar…", false, []⟩,
  ⟨"294", "Smoke Co…", false, []⟩,
  ⟨"295", "Seeds (M…", true, ["- rev. 201…"]⟩,
  ⟨"296", "Marriage…", false, []⟩,
  ⟨"297", "Civil Pa…", false, []⟩,
  ⟨"298", "Occupati…", false, []⟩,
  ⟨"299", "Foyle Ar…", false, []⟩,
  ⟨"3", "General …", false, []⟩,
  ⟨"30", "Parking …", false, []⟩,
  ⟨"300", "Taxis (2…", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"301", "Domestic…", false, ["Reg. 2 a…", "Reg. 13 …", "Reg. 21 …", "Reg. 22A…"]⟩,
  ⟨"302", "Taxi Lic…", true, ["- rev. 201…"]⟩,
  ⟨"303", "Taxi Ope…", true, ["- rev. 201…"]⟩,
  ⟨"304", "Pollutio…", false, []⟩,
  ⟨"305", "Financia…", false, []⟩,
  ⟨"306", "Rates (A…", false, []⟩,
  ⟨"307", "Nitrates…", false, ["- rev. wit…"]⟩,
  ⟨"308", "Phosphor…", false, ["- rev. wit…"]⟩,
  ⟨"309", "Educatio…", false, []⟩,
  ⟨"31", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"310", "Teachers…", false, ["Regs. - …", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 i…", "Reg. 10 …", "Reg. 13 …", "Reg. 23 …", "Reg. 33 …", "Reg. 34 …", "Reg. 39 …", "Reg. 65 …", "Reg. 73 …", "Reg. 74 …", "Reg. 143…", "Reg. 150…", "Reg. 181…", "Reg. 184…", "Reg. 189…", "Reg. 192…", "Reg. 204…", "Reg. 212…", "Reg. 219…", "Reg. 225…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 r…", "Sch. 3 a…", "Sch. 4 i…"]⟩,
  ⟨"311", "A29 Arma…", false, []⟩,
  ⟨"312", "Broadway…", false, []⟩,
  ⟨"313", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"314", "Templemo…", false, []⟩
]
private def catalogueNumbers : List String := ["28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
