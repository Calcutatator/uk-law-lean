import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"247", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Coolmore…", false, []⟩,
  ⟨"249", "Royal Ul…", false, ["Am. - 20…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 10A…", "Reg. 10B…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 19 …", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"25", "Asbestos…", false, ["- rev. wit…"]⟩,
  ⟨"250", "Soft Dri…", true, ["- rev. 199…"]⟩,
  ⟨"251", "Poultry …", false, []⟩,
  ⟨"252", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"253", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"254", "Unfair D…", true, ["- rev. 199…"]⟩,
  ⟨"255", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"256", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"257", "Educatio…", false, []⟩,
  ⟨"258", "Seed Pot…", false, []⟩,
  ⟨"259", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"26", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"260", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"261", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Artifici…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"263", "Extingui…", false, []⟩,
  ⟨"264", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Route A5…", false, []⟩,
  ⟨"266", "Legal Ai…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Companie…", false, ["- rev. wit…"]⟩,
  ⟨"268", "Packagin…", true, ["- rev. 200…"]⟩,
  ⟨"269", "Temporar…", true, []⟩,
  ⟨"27", "Health a…", false, []⟩,
  ⟨"270", "Destruct…", true, ["- rev. SI2…"]⟩,
  ⟨"271", "Road Rac…", true, []⟩,
  ⟨"272", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Curricul…", false, ["Rev. in …", "Art. 8 a…"]⟩,
  ⟨"274", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"275", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"276", "Planning…", false, []⟩,
  ⟨"277", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"278", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"279", "Game Bir…", false, []⟩,
  ⟨"28", "Income S…", true, ["- rev. 199…"]⟩,
  ⟨"280", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"281", "Road Rac…", true, []⟩,
  ⟨"282", "County C…", false, ["Sch. rev…"]⟩,
  ⟨"283", "Financia…", false, []⟩,
  ⟨"284", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"285", "Road Rac…", true, []⟩,
  ⟨"286", "Sheep Im…", false, []⟩,
  ⟨"287", "Pig Impr…", false, []⟩,
  ⟨"288", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Motor Ve…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["247", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "264", "266", "267", "268", "27", "270", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280", "282", "283", "284", "286", "287", "288", "289"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
