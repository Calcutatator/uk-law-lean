import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"504", "Roads (S…", false, ["Art. 2 r…"]⟩,
  ⟨"505", "Criminal…", false, []⟩,
  ⟨"506", "Health a…", false, ["Regs. 2,…", "Regs. 9 …"]⟩,
  ⟨"507", "Main Ave…", false, []⟩,
  ⟨"508", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"509", "Dangerou…", false, ["Mod. - 1…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 24 …", "Reg. 25 …", "Reg. 29 …", "Regs. 34…", "Sch. 1 a…", "Sch. 3 a…", "Sch. 6 a…"]⟩,
  ⟨"51", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"510", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"511", "Medicine…", false, []⟩,
  ⟨"512", "Bingham …", false, []⟩,
  ⟨"513", "Dunlady …", false, []⟩,
  ⟨"514", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"515", "Dealing …", false, []⟩,
  ⟨"516", "Classifi…", true, ["- rev. 201…"]⟩,
  ⟨"517", "Church S…", false, []⟩,
  ⟨"518", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"519", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"52", "Insider …", false, []⟩,
  ⟨"520", "Income-R…", false, ["Reg. 1 a…", "Reg. 3 r…"]⟩,
  ⟨"521", "Temporar…", true, []⟩,
  ⟨"522", "Feeding …", true, ["- rev 1992…"]⟩,
  ⟨"523", "Health a…", true, ["- rev 1992…"]⟩,
  ⟨"524", "Compulso…", true, ["- rev. 199…"]⟩,
  ⟨"525", "Interest…", true, ["- rev 1992…"]⟩,
  ⟨"526", "Marking …", true, ["- rev. 199…"]⟩,
  ⟨"527", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"528", "Social S…", false, []⟩,
  ⟨"529", "Queen St…", false, []⟩,
  ⟨"53", "Industri…", false, []⟩,
  ⟨"530", "Level Cr…", false, []⟩,
  ⟨"531", "Level Cr…", false, []⟩,
  ⟨"532", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"533", "Colleges…", false, []⟩,
  ⟨"534", "Churchil…", false, []⟩,
  ⟨"535", "Route C2…", false, []⟩,
  ⟨"536", "Electric…", true, ["- rev. 201…"]⟩,
  ⟨"537", "Judicial…", false, []⟩,
  ⟨"538", "Guarante…", false, []⟩,
  ⟨"539", "Private …", false, []⟩,
  ⟨"54", "Industri…", false, []⟩,
  ⟨"540", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"541", "Statutor…", false, []⟩,
  ⟨"542", "Social S…", false, []⟩,
  ⟨"543", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"544", "Level Cr…", false, []⟩,
  ⟨"545", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"546", "Fishing …", true, ["- rev. 199…"]⟩,
  ⟨"55", "Criminal…", false, []⟩,
  ⟨"56", "Social S…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["504", "505", "506", "508", "509", "51", "510", "514", "515", "516", "518", "519", "52", "520", "522", "523", "524", "525", "526", "527", "528", "53", "530", "531", "532", "533", "536", "537", "538", "539", "54", "540", "541", "542", "543", "544", "545", "546", "55", "56"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
