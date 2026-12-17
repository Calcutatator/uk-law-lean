import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"2", "Police R…", false, ["Regs. 1A…", "Reg. 1B …", "Reg. 2 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 9 a…"]⟩,
  ⟨"20", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"201", "Main Str…", false, []⟩,
  ⟨"202", "Prescrip…", false, []⟩,
  ⟨"203", "Magistra…", false, ["Rule 7 a…", "Rule 8 a…", "Sch. am.…"]⟩,
  ⟨"204", "Magistra…", false, []⟩,
  ⟨"205", "Food (Em…", true, ["- rev. 201…"]⟩,
  ⟨"206", "Medicine…", false, []⟩,
  ⟨"207", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"208", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"209", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"21", "Control …", false, ["Art. 5 r…"]⟩,
  ⟨"210", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"211", "Restrict…", false, []⟩,
  ⟨"212", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"213", "Social S…", false, ["Regs. 1,…", "Reg. 3 r…", "Reg. 6 r…"]⟩,
  ⟨"214", "Pneumoco…", false, []⟩,
  ⟨"215", "Feeding …", false, ["Regs. re…"]⟩,
  ⟨"216", "County C…", false, []⟩,
  ⟨"217", "Educatio…", false, []⟩,
  ⟨"218", "Route B2…", false, []⟩,
  ⟨"219", "Seagoe R…", false, []⟩,
  ⟨"22", "Companie…", false, []⟩,
  ⟨"220", "Lough Ro…", false, []⟩,
  ⟨"221", "Police (…", true, ["- rev. 200…"]⟩,
  ⟨"222", "Pressure…", false, ["Reg. 2 a…", "Sch. 1 P…", "Sch. 1 a…", "Sch. 4 a…"]⟩,
  ⟨"223", "Social S…", false, []⟩,
  ⟨"224", "Brownsto…", false, []⟩,
  ⟨"225", "Back Str…", false, []⟩,
  ⟨"226", "Footpath…", false, []⟩,
  ⟨"227", "Street W…", false, []⟩,
  ⟨"228", "Roads (C…", false, ["Sch. 1 r…"]⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Unsolici…", false, []⟩,
  ⟨"230", "Code of …", false, ["- rev. wit…"]⟩,
  ⟨"231", "Traffic …", false, ["Art. 1 a…", "Art. 4 s…", "Art. 6 a…", "Sch. 1 a…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 3 a…"]⟩,
  ⟨"232", "One-Way …", false, []⟩,
  ⟨"233", "Crown Co…", false, []⟩,
  ⟨"234", "Whole of…", false, []⟩,
  ⟨"235", "Artifici…", false, []⟩,
  ⟨"236", "Pharmace…", false, []⟩,
  ⟨"237", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"238", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"239", "Cullyram…", false, []⟩,
  ⟨"24", "Rates (R…", false, []⟩,
  ⟨"240", "Road Lin…", false, []⟩,
  ⟨"241", "Work in …", false, ["Reg 2. a…", "Reg 3. a…", "Reg. 5 a…", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …"]⟩,
  ⟨"242", "Oxford S…", false, []⟩,
  ⟨"243", "Level Cr…", false, []⟩,
  ⟨"244", "Level Cr…", false, []⟩,
  ⟨"245", "Rhone Ro…", false, []⟩,
  ⟨"246", "Lay Magi…", false, ["Art. 2 r…", "Art. 2 a…", "Sch. 5 a…"]⟩,
  ⟨"247", "Goods Ve…", false, []⟩,
  ⟨"248", "Specifie…", false, ["Sch am. …"]⟩,
  ⟨"249", "Movement…", false, []⟩,
  ⟨"25", "Taxis (W…", false, []⟩,
  ⟨"250", "Tullynac…", false, []⟩,
  ⟨"251", "Swanlinb…", false, []⟩,
  ⟨"252", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"254", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"255", "Foyle Ar…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6A …", "Sch. sub…"]⟩,
  ⟨"256", "Betting …", false, []⟩
]
private def catalogueNumbers : List String := ["2", "20", "200", "203", "204", "205", "207", "208", "209", "211", "213", "214", "215", "216", "217", "22", "221", "222", "223", "227", "23", "230", "233", "234", "235", "236", "237", "24", "241", "243", "244", "246", "247", "248", "249", "25", "252", "254", "255", "256"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
