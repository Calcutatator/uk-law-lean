import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"222", "Legal Ai…", false, []⟩,
  ⟨"223", "Street W…", false, []⟩,
  ⟨"224", "Family C…", false, []⟩,
  ⟨"225", "Social S…", false, []⟩,
  ⟨"226", "Road Rac…", true, []⟩,
  ⟨"227", "Road Rac…", true, []⟩,
  ⟨"228", "Offshore…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 9 a…", "Regs. 12…", "Reg. 18 …", "Reg. 19 …", "Reg. 23 …", "Reg. 24 …", "Reg. 26 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 r…"]⟩,
  ⟨"229", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"23", "Air Qual…", false, []⟩,
  ⟨"230", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"231", "Game Bir…", false, []⟩,
  ⟨"232", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"233", "On-Stree…", false, []⟩,
  ⟨"234", "Seymour …", false, []⟩,
  ⟨"235", "Road Rac…", true, []⟩,
  ⟨"236", "Road Rac…", true, []⟩,
  ⟨"237", "Off-Stre…", false, []⟩,
  ⟨"238", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"24", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"240", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"242", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"243", "Route A3…", false, []⟩,
  ⟨"244", "Road Rac…", true, []⟩,
  ⟨"245", "Temporar…", true, []⟩,
  ⟨"246", "Disclosu…", false, []⟩,
  ⟨"247", "Equipmen…", true, ["- rev. 201…"]⟩,
  ⟨"248", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"249", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Register…", false, []⟩,
  ⟨"250", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Offshore…", false, []⟩,
  ⟨"252", "Financia…", false, ["Regs. ap…", "Regs. 6,…"]⟩,
  ⟨"253", "Royal Ul…", false, []⟩,
  ⟨"254", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Road Rac…", true, []⟩,
  ⟨"256", "Route UR…", false, []⟩,
  ⟨"257", "Route B1…", false, []⟩,
  ⟨"258", "Arable A…", false, []⟩,
  ⟨"259", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"26", "Jobseeke…", false, ["Art. 2 a…"]⟩,
  ⟨"260", "Teachers…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 20 …", "Sch. rev…", "Sch. am.…"]⟩,
  ⟨"261", "Police a…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Marking …", false, ["Regs. Co…", "Reg. 2 a…"]⟩,
  ⟨"263", "Road Rac…", true, []⟩,
  ⟨"264", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Registra…", true, ["- rev. 200…"]⟩,
  ⟨"266", "Route C2…", false, []⟩,
  ⟨"267", "Juries (…", false, []⟩,
  ⟨"268", "Form of …", false, []⟩,
  ⟨"269", "Juries R…", false, ["Reg. 4 a…", "Sch. 1 a…", "Sch. 1A …"]⟩,
  ⟨"27", "Traffic …", false, ["Art. 1 a…"]⟩
]
private def catalogueNumbers : List String := ["222", "223", "224", "225", "228", "229", "23", "230", "231", "232", "233", "237", "238", "239", "24", "240", "241", "242", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "258", "259", "26", "260", "261", "262", "264", "265", "267", "268", "269", "27"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
