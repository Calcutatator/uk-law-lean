import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"307", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"308", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"309", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"31", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Local", true, []⟩,
  ⟨"311", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"312", "Industri…", false, ["Am. - 19…"]⟩,
  ⟨"313", "Local", true, []⟩,
  ⟨"314", "Official…", true, ["- rev. 198…"]⟩,
  ⟨"315", "Census R…", true, ["- rev. 199…"]⟩,
  ⟨"316", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Local", true, []⟩,
  ⟨"318", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Milk (Am…", false, ["- rev. Reg…"]⟩,
  ⟨"321", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"322", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"323", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"324", "Retail B…", true, ["- spent"]⟩,
  ⟨"325", "Retail B…", true, ["- spent"]⟩,
  ⟨"326", "Local", true, []⟩,
  ⟨"327", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"328", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"329", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"33", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"330", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"331", "Building…", false, []⟩,
  ⟨"332", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Mines an…", true, ["- rev. 201…"]⟩,
  ⟨"334", "Royal Ul…", false, ["Reg. 3 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Regs. 11…", "Reg. 14 …", "Reg. 15 …", "Sch. am.…"]⟩,
  ⟨"335", "Industri…", false, []⟩,
  ⟨"336", "Industri…", false, []⟩,
  ⟨"337", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"338", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"339", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"34", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"340", "Coarse F…", true, ["- rev. 198…"]⟩,
  ⟨"341", "Treatmen…", false, []⟩,
  ⟨"342", "Sugar Co…", true, ["- rev. 198…"]⟩,
  ⟨"343", "Judgment…", false, []⟩,
  ⟨"344", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"345", "Local", true, []⟩,
  ⟨"346", "Rules of…", false, ["Arrangem…", "Appl. wi…", "Am. - 19…", "Appendix…", "Saved - …", "Order 1 …", "Order 1,…", "Order 2,…", "Order 5,…", "Order 6,…", "Order, 6…", "Order 7,…", "Order 10…", "Order 11…", "Order 12…", "Order 13…", "Order 14…", "Order 15…", "Order 16…", "Order 18…", "Order 19…", "Order 22…", "Order 23…", "Order 25…", "Order 28…", "Order 29…", "Order 32…", "Order 38…", "Order 33…", "Order 37…", "Order 41…", "Order 42…", "Order 44…", "Order 45…", "Order 53…", "Order 55…", "Order 58…", "Order 60…", "Order 61…", "Order 62…", "Order 64…", "Order 65…", "Order 66…", "Order 69…", "Order 70…", "Order 71…", "Order 72…", "Order 73…", "Order 75…", "Order 76…", "Order 78…", "Order 79…", "Order 80…", "Order 82…", "Order 83…", "Order 84…", "Order 86…", "Order 88…", "Order 90…", "Order 91…", "Orders 9…", "Order 93…", "Order 94…", "Order 95…", "Order 97…", "Order 98…", "Sch. am.…", "Sch. 2 a…"]⟩,
  ⟨"347", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"349", "Suppleme…", false, ["Am. - 19…", "Regs. 3,…"]⟩
]
private def catalogueNumbers : List String := ["307", "308", "309", "311", "312", "314", "315", "316", "318", "319", "320", "321", "322", "323", "324", "325", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "346", "347", "348", "349"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
