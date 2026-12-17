import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"179", "Traffic …", false, []⟩,
  ⟨"18", "Sweetene…", true, ["- rev. 201…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Teachers…", false, []⟩,
  ⟨"182", "Regulati…", false, ["Table su…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…"]⟩,
  ⟨"183", "Feedings…", false, []⟩,
  ⟨"184", "Medicate…", false, []⟩,
  ⟨"185", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"186", "Children…", false, []⟩,
  ⟨"187", "Gender R…", false, []⟩,
  ⟨"188", "Statutor…", false, []⟩,
  ⟨"189", "Children…", false, []⟩,
  ⟨"19", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"190", "Welfare …", false, []⟩,
  ⟨"191", "Rules of…", false, []⟩,
  ⟨"192", "Pensions…", false, []⟩,
  ⟨"193", "Occupati…", false, ["Reg. 2 a…"]⟩,
  ⟨"194", "Pension …", false, ["Reg. 2 r…"]⟩,
  ⟨"195", "Flush Ro…", false, []⟩,
  ⟨"196", "Route C5…", false, []⟩,
  ⟨"197", "Fortwill…", false, []⟩,
  ⟨"198", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Employer…", true, ["- rev. 200…"]⟩,
  ⟨"20", "Occupati…", false, []⟩,
  ⟨"200", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"201", "Miscella…", false, ["Regs. 3 …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"202", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"203", "Criminal…", false, []⟩,
  ⟨"204", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"205", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"206", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"207", "Racolpa …", false, []⟩,
  ⟨"208", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"209", "Genetica…", false, ["Sch. am.…"]⟩,
  ⟨"21", "Rates (R…", false, []⟩,
  ⟨"210", "Material…", true, ["- rev. 200…"]⟩,
  ⟨"211", "Road Rac…", true, []⟩,
  ⟨"212", "Road Tra…", false, []⟩,
  ⟨"213", "Prohibit…", false, []⟩,
  ⟨"214", "Loughsho…", false, []⟩,
  ⟨"215", "Westrock…", false, []⟩,
  ⟨"216", "Road Rac…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Seagoe R…", false, []⟩,
  ⟨"218", "Kirk Roa…", false, []⟩,
  ⟨"219", "Unfair A…", false, []⟩,
  ⟨"22", "Motor Ve…", false, []⟩,
  ⟨"220", "Road Rac…", true, []⟩,
  ⟨"221", "Children…", false, ["Reg. 8 a…"]⟩,
  ⟨"222", "Planning…", false, ["Regs. re…", "Applied …", "Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 5A …", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12,…", "Reg. 14 …", "Reg. 15 …", "Reg. 16A…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"223", "Medicine…", false, []⟩,
  ⟨"224", "Seven Mi…", false, []⟩,
  ⟨"225", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"226", "Health a…", false, []⟩,
  ⟨"227", "Registra…", false, ["Reg. 2 a…"]⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Pollutio…", true, ["- rev. 200…"]⟩,
  ⟨"23", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"230", "Health a…", false, []⟩
]
private def catalogueNumbers : List String := ["18", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "209", "21", "210", "212", "219", "22", "221", "222", "226", "227", "229", "23", "230"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
