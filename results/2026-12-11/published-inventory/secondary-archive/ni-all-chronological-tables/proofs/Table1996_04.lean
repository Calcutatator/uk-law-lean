import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"270", "Road Rac…", true, []⟩,
  ⟨"271", "Road Rac…", true, []⟩,
  ⟨"272", "Northern…", false, []⟩,
  ⟨"273", "Diseases…", false, []⟩,
  ⟨"274", "Equine V…", false, []⟩,
  ⟨"275", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"276", "Industri…", false, []⟩,
  ⟨"277", "Road Rac…", true, []⟩,
  ⟨"278", "Route A4…", false, []⟩,
  ⟨"279", "Route B1…", false, []⟩,
  ⟨"28", "Route A3…", false, []⟩,
  ⟨"280", "Disabili…", false, []⟩,
  ⟨"281", "Crown Co…", false, []⟩,
  ⟨"282", "Rules of…", false, []⟩,
  ⟨"283", "Rules of…", false, []⟩,
  ⟨"284", "Pensions…", false, []⟩,
  ⟨"285", "Jobseeke…", false, []⟩,
  ⟨"286", "Food Saf…", false, []⟩,
  ⟨"287", "Dairy Pr…", true, ["- rev. 201…"]⟩,
  ⟨"288", "Child Be…", false, ["Reg. 5 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 11 …"]⟩,
  ⟨"289", "Social S…", false, ["Reg. 9 r…", "Reg. 11 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Regs. 20…", "Reg. 22 …"]⟩,
  ⟨"29", "Route U5…", false, []⟩,
  ⟨"290", "Social S…", false, []⟩,
  ⟨"291", "Income-R…", true, ["- rev. 199…"]⟩,
  ⟨"292", "Police a…", false, []⟩,
  ⟨"293", "County C…", false, []⟩,
  ⟨"294", "County C…", false, []⟩,
  ⟨"295", "County C…", false, []⟩,
  ⟨"296", "Divorce …", true, ["- rev. 200…"]⟩,
  ⟨"297", "Children…", false, []⟩,
  ⟨"298", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Temporar…", true, []⟩,
  ⟨"30", "Employer…", false, ["Regs. 5,…", "Reg. 13 …"]⟩,
  ⟨"300", "Children…", false, ["Art. 1 a…", "Art. 2 a…", "Art. 3 r…", "Art. 3 a…", "Art. 4 a…", "Art. 5A …", "Art. 7 r…", "Art. 9A …", "Art. 15 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"301", "Children…", false, []⟩,
  ⟨"302", "Juvenile…", false, []⟩,
  ⟨"303", "County C…", false, []⟩,
  ⟨"304", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"305", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"306", "Medicine…", false, []⟩,
  ⟨"307", "Pensions…", false, []⟩,
  ⟨"308", "Temporar…", true, []⟩,
  ⟨"309", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"31", "Route A3…", false, []⟩,
  ⟨"310", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"311", "Fodder P…", true, ["- rev. 200…"]⟩,
  ⟨"312", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"313", "Vegetabl…", true, ["- rev. 200…"]⟩,
  ⟨"314", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"315", "Temporar…", true, []⟩,
  ⟨"316", "Police (…", false, []⟩,
  ⟨"317", "Child Su…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg.4 re…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 a…"]⟩,
  ⟨"318", "Income S…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["272", "273", "274", "275", "276", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "30", "300", "301", "302", "304", "305", "307", "309", "310", "311", "312", "313", "316", "317", "318"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
