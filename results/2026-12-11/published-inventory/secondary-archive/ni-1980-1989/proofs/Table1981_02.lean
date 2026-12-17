import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"192", "Solvents…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Miscella…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"195", "Matrimon…", false, ["- rev. wit…"]⟩,
  ⟨"196", "Matrimon…", false, ["Rule 9 s…"]⟩,
  ⟨"197", "Not prin…", true, []⟩,
  ⟨"198", "Not prin…", true, []⟩,
  ⟨"199", "European…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Road Tra…", false, ["Reg. 2 s…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 r…"]⟩,
  ⟨"20", "Statutor…", false, []⟩,
  ⟨"200", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Not prin…", true, []⟩,
  ⟨"202", "Not prin…", true, []⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Prohibit…", false, []⟩,
  ⟨"205", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"206", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"207", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"208", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"209", "Not prin…", true, []⟩,
  ⟨"21", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"210", "Sea-Fish…", true, ["- rev. 198…"]⟩,
  ⟨"211", "Ulster S…", false, []⟩,
  ⟨"212", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"214", "Electric…", false, []⟩,
  ⟨"215", "Suppleme…", false, ["Am. - 19…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 10 …"]⟩,
  ⟨"216", "Royal Ul…", false, ["Pt. III …"]⟩,
  ⟨"217", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"218", "Closing …", false, []⟩,
  ⟨"219", "Not prin…", true, []⟩,
  ⟨"22", "Roads (C…", false, ["Heading …", "Regs. 1,…"]⟩,
  ⟨"220", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"221", "Local Go…", true, ["- spent"]⟩,
  ⟨"222", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"223", "Baking W…", false, ["Sch. 2 -…"]⟩,
  ⟨"224", "Rules of…", false, []⟩,
  ⟨"225", "County C…", false, ["Arrangem…", "Appl. wi…", "Am. - 19…", "Rev. in …", "Rule 149…", "Rules 14…", "Order 1 …", "Order 2 …", "Order 3 …", "Order 4 …", "Order 5 …", "Order 6 …", "Order 6A…", "Order 7,…", "Order 8,…", "Order 9 …", "Order 10…", "Order 11…", "Order 12…", "Order 13…", "Order 14…", "Order 15…", "Order 16…", "Order 19…", "Order 21…", "Order 22…", "Order 23…", "Order 24…", "Order 25…", "Order 26…", "Order 27…", "Order 29…", "Order 30…", "Order 32…", "Order 33…", "Order 35…", "Order 37…", "Order 39…", "Order 40…", "Order 41…", "Order 42…", "Order 43…", "Order 44…", "Order 45…", "Order 46…", "Order 47…", "Order 48…", "Order 49…", "Order 50…", "Order 51…", "Order 52…", "Order 53…", "Order 54…", "Order 55…", "Order 56…", "Order 57…", "Order 58…", "Appendix…"]⟩,
  ⟨"226", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"227", "Not prin…", true, []⟩,
  ⟨"228", "Meat Ins…", false, []⟩,
  ⟨"229", "Linguist…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"230", "Industri…", false, []⟩,
  ⟨"231", "Pensions…", false, ["Am. - 19…", "Arrangem…", "Rule 2 a…", "Rule 2 r…", "Rule 2A …", "Rule 3 a…", "Rule 3 r…", "Rule 4 a…", "Rule 5A …", "Rule 6 a…", "Rule 8 r…", "Rule 10 …", "Rule 11 …", "Rule 12 …", "Rule 14 …", "Rule 15 …", "Rule 18 …", "Rule 19 …", "Rule 20 …", "Rule 20A…", "Rule 21 …", "Rule 22 …", "Rule 23 …", "Rule 24 …", "Rule 25 …", "Rule 26 …", "Rule 27 …", "Rules 28…", "Rule 28 …", "Rule 30 …", "Rule 31 …", "Rule 33 …", "Rule 34 …", "Sch. 1 r…"]⟩,
  ⟨"232", "Linen an…", true, ["- rev. w.e…"]⟩,
  ⟨"233", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"234", "Milk Reg…", true, ["- rev. 198…"]⟩,
  ⟨"235", "Not prin…", true, []⟩,
  ⟨"236", "Not prin…", true, []⟩,
  ⟨"237", "Not prin…", true, []⟩,
  ⟨"238", "Game Bir…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["192", "193", "194", "195", "196", "199", "2", "20", "200", "204", "205", "206", "207", "208", "21", "211", "212", "213", "214", "215", "216", "217", "218", "22", "220", "221", "222", "223", "224", "225", "226", "228", "229", "23", "230", "231", "232", "233", "234", "238"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel
