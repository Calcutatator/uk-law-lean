import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"286", "Reportin…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Electric…", false, []⟩,
  ⟨"288", "Kava-kav…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"289", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"29", "Register…", false, []⟩,
  ⟨"290", "Student …", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"291", "Contact …", false, []⟩,
  ⟨"292", "General …", true, ["- rev. 200…"]⟩,
  ⟨"293", "Disabili…", false, []⟩,
  ⟨"294", "Industri…", false, []⟩,
  ⟨"295", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"296", "Dutch Po…", true, ["- rev. 200…"]⟩,
  ⟨"297", "Potatoes…", false, []⟩,
  ⟨"298", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Social S…", false, ["Reg. 2 r…", "Reg. 8 a…"]⟩,
  ⟨"3", "Firearms…", false, []⟩,
  ⟨"30", "Food (Pi…", true, ["- rev. 201…"]⟩,
  ⟨"300", "Hazardou…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 2B …", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Regs. 16…", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 24 …", "Reg. 35 …", "Reg. 37 …", "Reg. 38 …", "Reg. 40 …", "Reg. 42 …", "Reg. 43 …", "Reg. 45 …", "Reg. 47 …", "Reg. 48 …", "Schs. 1,…", "Schs. 3,…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 7 a…", "Sch. 10 …"]⟩,
  ⟨"301", "List of …", true, ["- rev. 201…"]⟩,
  ⟨"302", "Prohibit…", false, []⟩,
  ⟨"303", "Educatio…", false, []⟩,
  ⟨"304", "Trossach…", false, []⟩,
  ⟨"305", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"306", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"307", "Legal Ai…", false, ["Sch. 4 a…"]⟩,
  ⟨"308", "Lissue W…", false, []⟩,
  ⟨"309", "Educatio…", false, []⟩,
  ⟨"31", "Energy (…", false, []⟩,
  ⟨"310", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"311", "General …", false, []⟩,
  ⟨"312", "Prohibit…", false, []⟩,
  ⟨"313", "Castle R…", false, []⟩,
  ⟨"314", "Rules of…", false, []⟩,
  ⟨"315", "Road Rac…", true, []⟩,
  ⟨"316", "Road Rac…", true, []⟩,
  ⟨"317", "Tullaghm…", false, []⟩,
  ⟨"318", "Knockagh…", false, []⟩,
  ⟨"319", "Children…", false, ["Art. 3 r…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"32", "Water Re…", false, ["- rev. wit…"]⟩,
  ⟨"320", "Planning…", false, []⟩,
  ⟨"321", "Pensions…", false, []⟩,
  ⟨"322", "Gilford …", false, []⟩,
  ⟨"323", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"324", "Children…", false, ["Appl. wi…", "Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"325", "Passenge…", false, ["Regs. 2,…"]⟩,
  ⟨"326", "Court Se…", false, []⟩,
  ⟨"327", "Whole of…", false, []⟩,
  ⟨"328", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"329", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Social S…", false, []⟩,
  ⟨"330", "Fish Hea…", true, ["- rev. 200…"]⟩,
  ⟨"331", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["286", "287", "288", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "303", "305", "306", "307", "309", "31", "310", "311", "314", "319", "32", "320", "321", "323", "324", "325", "326", "327", "329", "33", "330", "331"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
