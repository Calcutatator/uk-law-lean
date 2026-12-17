import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"317", "Glebe Ro…", false, []⟩,
  ⟨"318", "Northwoo…", false, []⟩,
  ⟨"319", "Bank Par…", false, []⟩,
  ⟨"32", "Pension …", false, []⟩,
  ⟨"320", "Belfast …", false, []⟩,
  ⟨"321", "Material…", true, ["- rev. 201…"]⟩,
  ⟨"322", "Food Irr…", false, []⟩,
  ⟨"323", "Feed (Sa…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 10 …", "Regs. 13…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 24 …", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"324", "Rates (U…", false, []⟩,
  ⟨"325", "Fire Saf…", false, ["Reg. 2 r…", "Reg. 2 a…"]⟩,
  ⟨"326", "Gas (App…", false, []⟩,
  ⟨"327", "Welfare …", false, []⟩,
  ⟨"328", "Fire and…", false, []⟩,
  ⟨"329", "Planning…", false, []⟩,
  ⟨"33", "Food for…", true, ["- rev. 201…"]⟩,
  ⟨"330", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"331", "Bog Road…", false, []⟩,
  ⟨"332", "Social S…", false, []⟩,
  ⟨"333", "Bus Lane…", false, []⟩,
  ⟨"334", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"335", "Contamin…", true, ["- rev. 201…"]⟩,
  ⟨"336", "Safeguar…", false, []⟩,
  ⟨"337", "Social S…", false, []⟩,
  ⟨"338", "Foodstuf…", true, ["- rev. 201…"]⟩,
  ⟨"339", "Welfare …", false, []⟩,
  ⟨"34", "Road Rac…", true, []⟩,
  ⟨"340", "Social S…", false, []⟩,
  ⟨"341", "Welform …", false, []⟩,
  ⟨"342", "Sunningh…", false, []⟩,
  ⟨"343", "Genetica…", true, ["- rev. 201…"]⟩,
  ⟨"344", "Social F…", false, ["Reg. 2 a…"]⟩,
  ⟨"345", "Social S…", false, []⟩,
  ⟨"346", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"347", "Employme…", false, []⟩,
  ⟨"348", "Police P…", false, []⟩,
  ⟨"349", "Criminal…", false, []⟩,
  ⟨"35", "Dill Roa…", false, []⟩,
  ⟨"350", "Seed Pot…", true, ["- rev. 201…"]⟩,
  ⟨"351", "Social F…", false, []⟩,
  ⟨"352", "Travelli…", false, []⟩
]
private def catalogueNumbers : List String := ["317", "318", "319", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
