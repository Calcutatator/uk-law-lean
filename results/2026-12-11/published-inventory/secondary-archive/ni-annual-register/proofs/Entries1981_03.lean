import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"238", "Game Bir…", true, ["- expired"]⟩,
  ⟨"239", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"24", "Sea Fish…", false, []⟩,
  ⟨"240", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Level Cr…", false, ["Sch. 3 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

