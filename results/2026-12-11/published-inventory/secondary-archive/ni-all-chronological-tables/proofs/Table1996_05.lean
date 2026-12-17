import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"319", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"32", "Driver &…", false, ["Sch. 1 a…"]⟩,
  ⟨"320", "Non-auto…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Rules of…", false, []⟩,
  ⟨"322", "Family P…", false, ["Arrangem…", "Part. II…", "Rule 1.3…", "Rule 2.1…", "Rule 2.3…", "Rule 2.6…", "Rules 2.…", "Rule 2.7…", "Rule 2.9…", "Rule 2.2…", "Rule 2.4…", "Rule 2.5…", "Rule 3.1…", "Rule 3.2…", "Rule 3.3…", "Rule 3.4…", "Rule 3.5…", "Rule 3.7…", "Rule 3.9…", "Rules 3.…", "Rules 4A…", "Rules 4B…", "Rules 4C…", "Rule 4C.…", "Rule 4.5…", "Rule 4.9…", "Rule 4.1…", "Rule 4.2…", "Rule 4.3…", "Rules 4.…", "Rule 5.1…", "Rule 5.3…", "Rule 5.4…", "Rule 6.3…", "Rule 6.5…", "Rule 7.4…", "Rule 7.7…", "Rule 7.8…", "Rule 7.9…", "Rule 7.1…", "Rule 8.1…", "Rule 8.2…", "Rule 8.3…", "Rules 8.…", "Rule 8.4…", "Rule 8.5…", "Rule 8.6…", "Rule M5 …", "Rule M6 …", "Forms A1…", "Forms F1…", "Form M32…", "Form M33…", "Form M34…", "Form M35…", "Form M36…", "Appendix…"]⟩,
  ⟨"323", "Magistra…", false, ["Rule 1 a…", "Rule 2 a…", "Rule 4 a…", "Rule 5 a…", "Rule 9 a…", "Rule 10 …", "Rule 18A…", "Rules 21…", "Rule 21L…", "Rule 21M…", "Rule 21N…", "Rule 21P…", "Rule 21R…", "Rule 21S…", "Rule 21T…", "Rule 21U…", "Rule 21V…", "Rule 21X…", "Rule 21Y…", "Rule 23 …", "Rule 25 …", "Rule 25A…", "Sch. 1 a…", "Sch. 1 F…", "Sch 1 Fo…", "Sch. 2 a…"]⟩,
  ⟨"324", "Magistra…", false, ["Rule 1 a…", "Rule 2A …", "Rule 3 a…", "Rule 4 a…", "Rule 5 a…", "Rule 6 a…", "Rule 6 r…", "Rule 8 a…", "Rule 8A …", "Rule 9 a…", "Rules 10…", "Rule 12A…", "Rule 15 …", "Rule 15A…", "Rule 15B…", "Rule 16 …", "Sch. 1 a…", "Sch. 1, …", "Sch. 1 F…"]⟩,
  ⟨"325", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"326", "Route B1…", false, []⟩,
  ⟨"327", "Social S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"328", "Educatio…", false, []⟩,
  ⟨"329", "Educatio…", false, []⟩,
  ⟨"33", "Roads (S…", false, ["Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"330", "Curricul…", false, ["- rev. wit…"]⟩,
  ⟨"331", "Curricul…", false, []⟩,
  ⟨"332", "Curricul…", false, []⟩,
  ⟨"333", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"335", "Curricul…", false, []⟩,
  ⟨"336", "Curricul…", false, []⟩,
  ⟨"337", "Curricul…", false, []⟩,
  ⟨"338", "Curricul…", false, ["- rev. wit…"]⟩,
  ⟨"339", "Curricul…", false, []⟩,
  ⟨"34", "Roads (S…", false, []⟩,
  ⟨"340", "Curricul…", false, []⟩,
  ⟨"341", "Curricul…", false, []⟩,
  ⟨"342", "Curricul…", false, []⟩,
  ⟨"343", "Royal Ul…", false, []⟩,
  ⟨"344", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"345", "Social S…", false, ["Mod. - 2…"]⟩,
  ⟨"346", "Curricul…", false, []⟩,
  ⟨"347", "Curricul…", false, []⟩,
  ⟨"348", "Curricul…", false, []⟩,
  ⟨"349", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"35", "Ferry Sl…", false, []⟩,
  ⟨"350", "Curricul…", false, []⟩,
  ⟨"351", "Curricul…", true, ["- rev. 200…"]⟩,
  ⟨"352", "Taxis (S…", true, ["- rev. 200…"]⟩,
  ⟨"353", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"354", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"355", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"356", "Jobseeke…", false, ["Reg. 17 …"]⟩
]
private def catalogueNumbers : List String := ["319", "32", "320", "321", "322", "323", "324", "325", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
