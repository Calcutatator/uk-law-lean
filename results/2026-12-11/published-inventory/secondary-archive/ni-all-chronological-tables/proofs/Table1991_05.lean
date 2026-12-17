import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"334", "Rules of…", false, []⟩,
  ⟨"335", "Rules of…", false, []⟩,
  ⟨"336", "Educatio…", false, []⟩,
  ⟨"337", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"338", "Income S…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 9 r…", "Regs. 11…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …"]⟩,
  ⟨"339", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Road Rac…", true, []⟩,
  ⟨"340", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"341", "Income S…", false, []⟩,
  ⟨"342", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"344", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"345", "Income S…", false, ["Reg. 2 r…"]⟩,
  ⟨"346", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"347", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"348", "Voluntar…", false, ["Sch. rev…"]⟩,
  ⟨"349", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"35", "Road Rac…", true, []⟩,
  ⟨"350", "\"Zebra\" …", true, ["- rev. 200…"]⟩,
  ⟨"351", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"352", "Level Cr…", false, []⟩,
  ⟨"353", "Level Cr…", false, []⟩,
  ⟨"354", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"357", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Temporar…", true, []⟩,
  ⟨"359", "Housing …", false, []⟩,
  ⟨"36", "Road Rac…", true, []⟩,
  ⟨"360", "Angling …", false, []⟩,
  ⟨"361", "Fisherie…", false, []⟩,
  ⟨"362", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"363", "Temporar…", true, []⟩,
  ⟨"364", "Insolven…", false, ["Rules mo…", "Rules re…", "Appl. wi…", "Pt. I-IV…", "Pt. I am…", "Pt. I mo…", "Pt. AI i…", "Pt. II s…", "Pt. IV a…", "Pt. V am…", "Pt. V Ch…", "Pt. VA i…", "Pt. VI a…", "Pt. VIII…", "Pt. VIA …", "Pts. VII…", "Chapter …", "Chapters…", "Rule 0 a…", "Rule 0.2…", "Rule 1 a…", "Rule 1 r…", "Rule 2 a…", "Rule 2 r…", "Rule 3 a…", "Rule 3 r…", "Rule 4 a…", "Rule 4 e…", "Rule 4 r…", "Rule 5 a…", "Rule 5 r…", "Rule 5A …", "Rule 6 a…", "Rule 6 r…", "Rule 6A …", "Rule 7 a…", "Rule 7 m…", "Rule 7 r…", "Rule 8 a…", "Rule 8 r…", "Rule 9 a…", "Rule 9 r…", "Rule 10 …", "Rule 11 …", "Rule 12 …", "Rule 40 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 i…", "Sch. 4 a…", "Section …"]⟩,
  ⟨"365", "Administ…", false, ["Sch. 1 P…", "Sch. 3, …"]⟩,
  ⟨"366", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Insolven…", false, ["- rev. wit…"]⟩,
  ⟨"368", "Insolven…", false, ["- rev. wit…"]⟩,
  ⟨"369", "Companie…", false, []⟩,
  ⟨"37", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 s…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg, 11A…", "Reg. 11B…", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 14A…", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Regs. 27…", "Reg. 27B…", "Sch. 1 r…", "Sch. 3 a…"]⟩,
  ⟨"370", "Temporar…", true, []⟩,
  ⟨"371", "Miscella…", true, ["- rev. 201…"]⟩,
  ⟨"372", "Poultry …", false, []⟩,
  ⟨"373", "Motor Ca…", true, ["- rev. 200…"]⟩,
  ⟨"374", "Financia…", false, []⟩,
  ⟨"375", "Industri…", false, []⟩
]
private def catalogueNumbers : List String := ["334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "357", "359", "360", "361", "362", "364", "365", "366", "367", "368", "369", "37", "371", "372", "373", "374", "375"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
