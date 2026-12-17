import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"518", "Taxis (S…", false, []⟩,
  ⟨"519", "Welfare …", false, []⟩,
  ⟨"52", "Organic …", false, []⟩,
  ⟨"520", "Civil Pa…", false, []⟩,
  ⟨"521", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"522", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"523", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"524", "Fishery …", true, ["- rev. 200…"]⟩,
  ⟨"525", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"526", "Plant Pr…", true, ["- rev. 201…"]⟩,
  ⟨"527", "Lisburn …", false, []⟩,
  ⟨"528", "Pond Par…", false, []⟩,
  ⟨"529", "Derriagh…", true, ["- rev. 201…"]⟩,
  ⟨"53", "Tubercul…", false, []⟩,
  ⟨"530", "Roads (S…", false, ["Art. 4 r…", "Art. 5 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"531", "Civil Pa…", false, []⟩,
  ⟨"532", "Civil Pa…", false, []⟩,
  ⟨"533", "Health a…", false, []⟩,
  ⟨"534", "Health a…", false, []⟩,
  ⟨"535", "Sheep an…", false, ["- rev. wit…"]⟩,
  ⟨"536", "Civil Pa…", false, ["Sch. 1 r…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"537", "Railways…", true, ["- rev. 201…"]⟩,
  ⟨"538", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"539", "Social S…", false, ["Reg. 5 r…"]⟩,
  ⟨"54", "Police (…", false, []⟩,
  ⟨"540", "Financia…", false, []⟩,
  ⟨"541", "Social S…", false, []⟩,
  ⟨"542", "Civil Pa…", false, []⟩,
  ⟨"543", "Pensions…", false, []⟩,
  ⟨"544", "Social S…", false, ["Sch. 2 a…"]⟩,
  ⟨"545", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"546", "Feed (Hy…", true, ["- rev. 201…"]⟩,
  ⟨"547", "Police S…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 19A…", "Reg. 21 …", "Reg. 23 …"]⟩,
  ⟨"548", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"549", "Meat (Of…", true, ["- rev. 200…"]⟩,
  ⟨"55", "Pension …", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 8 a…", "Reg. 10 …"]⟩,
  ⟨"550", "Income-r…", false, ["Reg. 3 r…"]⟩,
  ⟨"551", "Provisio…", true, ["- rev. 201…"]⟩,
  ⟨"552", "Non-Dome…", true, ["- rev. 200…"]⟩,
  ⟨"553", "Rates (A…", true, ["- rev. 200…"]⟩,
  ⟨"554", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"555", "Loading …", false, []⟩,
  ⟨"556", "Meat (Ex…", true, ["- rev. 201…"]⟩,
  ⟨"557", "Medicine…", false, []⟩,
  ⟨"558", "Family P…", false, []⟩,
  ⟨"559", "Magistra…", false, []⟩
]
private def catalogueNumbers : List String := ["518", "519", "52", "520", "521", "522", "523", "524", "525", "526", "53", "531", "532", "533", "534", "535", "536", "537", "538", "539", "54", "540", "541", "542", "543", "544", "545", "546", "547", "548", "549", "55", "550", "551", "552", "553", "554", "556", "558", "559"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
