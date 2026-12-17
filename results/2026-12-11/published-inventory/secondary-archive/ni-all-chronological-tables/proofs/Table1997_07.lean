import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"429", "Social S…", false, ["Reg. 2 a…", "Reg. 12 …"]⟩,
  ⟨"43", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"430", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"431", "Councill…", false, ["- rev. wit…"]⟩,
  ⟨"432", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"433", "Dorans H…", false, []⟩,
  ⟨"434", "Laurel H…", false, []⟩,
  ⟨"435", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"436", "Companie…", false, []⟩,
  ⟨"437", "Social F…", false, ["Reg. 2 r…"]⟩,
  ⟨"438", "Primary …", false, []⟩,
  ⟨"439", "Secondar…", false, []⟩,
  ⟨"44", "Extingui…", false, []⟩,
  ⟨"440", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"441", "National…", false, []⟩,
  ⟨"442", "Medicine…", false, []⟩,
  ⟨"443", "Medicine…", false, []⟩,
  ⟨"444", "Dermott …", false, []⟩,
  ⟨"445", "Route U1…", false, []⟩,
  ⟨"446", "Route A5…", false, []⟩,
  ⟨"447", "Dunmore …", false, []⟩,
  ⟨"448", "Police (…", false, []⟩,
  ⟨"449", "Social S…", false, []⟩,
  ⟨"45", "Industri…", false, []⟩,
  ⟨"450", "Foods In…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 8 r…", "Sch. 1 a…"]⟩,
  ⟨"451", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"452", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"453", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"454", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"455", "Reportin…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Regs. 5 …", "Reg. 8 a…", "Reg. 13 …", "Sch. 2 a…", "Sch. 5 a…", "Sch. 7 r…", "Sch. 7 a…"]⟩,
  ⟨"456", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"457", "Commissi…", false, []⟩,
  ⟨"458", "Optical …", false, []⟩,
  ⟨"459", "Route A2…", false, []⟩,
  ⟨"46", "Industri…", false, []⟩,
  ⟨"460", "Route DR…", false, []⟩,
  ⟨"461", "Welfare …", false, []⟩,
  ⟨"462", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"463", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"464", "Royal Ul…", false, []⟩,
  ⟨"465", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"466", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"467", "Urban Cl…", false, []⟩,
  ⟨"468", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"469", "Control …", false, []⟩,
  ⟨"47", "Abbotts …", false, []⟩,
  ⟨"470", "Plant Pr…", true, ["- rev. SI2…"]⟩,
  ⟨"471", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"472", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"473", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"474", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"475", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"476", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"477", "Arable A…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["429", "43", "430", "431", "432", "435", "436", "437", "438", "439", "440", "441", "448", "449", "45", "450", "451", "452", "453", "454", "455", "456", "457", "458", "46", "461", "462", "463", "464", "466", "468", "469", "470", "471", "472", "473", "474", "475", "476", "477"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
