import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"310", "Children…", false, []⟩,
  ⟨"311", "Declarat…", false, []⟩,
  ⟨"312", "Home Los…", false, []⟩,
  ⟨"313", "Grammar …", true, ["- rev. 200…"]⟩,
  ⟨"314", "Companie…", false, []⟩,
  ⟨"315", "Police S…", false, []⟩,
  ⟨"316", "Medicine…", false, []⟩,
  ⟨"317", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"318", "M2 (Cros…", false, []⟩,
  ⟨"319", "Service …", false, []⟩,
  ⟨"32", "Roads (S…", false, ["Art. 4 r…", "Sch. 2 r…"]⟩,
  ⟨"320", "Trunk Ro…", false, []⟩,
  ⟨"321", "Motor Ve…", false, []⟩,
  ⟨"322", "Equal Pa…", false, []⟩,
  ⟨"323", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Magistra…", false, ["Rule 2 a…", "Rule 3 a…", "Rule 4 a…", "Rule 5 i…", "Sch. am.…"]⟩,
  ⟨"325", "Animals …", false, []⟩,
  ⟨"326", "Court Fu…", false, []⟩,
  ⟨"327", "Prohibit…", false, []⟩,
  ⟨"328", "Traffic …", false, []⟩,
  ⟨"329", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"33", "Novel Fo…", true, ["- rev. 201…"]⟩,
  ⟨"330", "Footpath…", false, []⟩,
  ⟨"331", "Main Str…", false, []⟩,
  ⟨"332", "Larkfiel…", false, []⟩,
  ⟨"333", "Open-End…", false, []⟩,
  ⟨"334", "Company …", false, []⟩,
  ⟨"335", "Open-End…", false, ["Regs. am…", "Reg. 2 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 25 …", "Reg. 27 …", "Reg. 42 …", "Reg. 79 …", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 r…"]⟩,
  ⟨"336", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"337", "Supreme …", false, []⟩,
  ⟨"338", "County C…", false, []⟩,
  ⟨"339", "Magistra…", false, []⟩,
  ⟨"34", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"340", "Family P…", false, []⟩,
  ⟨"341", "Judgemen…", false, []⟩,
  ⟨"342", "Supreme …", false, []⟩,
  ⟨"343", "Housing …", false, []⟩,
  ⟨"344", "Domestic…", false, []⟩,
  ⟨"345", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"346", "Food Saf…", false, []⟩,
  ⟨"347", "Warden S…", false, []⟩,
  ⟨"348", "Westland…", false, []⟩,
  ⟨"349", "Dalewood…", false, []⟩,
  ⟨"35", "Waste In…", true, ["- rev. 201…"]⟩,
  ⟨"350", "Trunk Ro…", true, ["- rev. 201…"]⟩,
  ⟨"351", "Back Str…", false, []⟩,
  ⟨"352", "Betting …", false, []⟩,
  ⟨"353", "Gaming M…", false, []⟩,
  ⟨"354", "Social F…", false, []⟩,
  ⟨"355", "Goods Ve…", false, []⟩,
  ⟨"356", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"357", "Extingui…", false, []⟩,
  ⟨"358", "Temporar…", true, []⟩,
  ⟨"359", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"36", "Solvent …", true, ["- rev. 201…"]⟩,
  ⟨"360", "Motor Ve…", false, []⟩,
  ⟨"361", "Brucello…", false, ["Pt. 3 re…", "Art. 2 a…", "Art. 5 a…", "Art. 16 …", "Art. 20 …", "Sch. 1 a…"]⟩,
  ⟨"362", "Diseases…", false, []⟩
]
private def catalogueNumbers : List String := ["310", "311", "312", "313", "314", "315", "317", "318", "321", "322", "323", "324", "325", "326", "33", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "35", "352", "353", "354", "355", "356", "36", "360", "361", "362"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
