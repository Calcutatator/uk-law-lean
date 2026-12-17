import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"279", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"28", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"280", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"281", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"283", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"284", "Temporar…", true, []⟩,
  ⟨"285", "Magistra…", false, []⟩,
  ⟨"286", "Rules of…", false, []⟩,
  ⟨"287", "Carnavy …", false, []⟩,
  ⟨"288", "Brownlow…", false, []⟩,
  ⟨"289", "Portadow…", false, []⟩,
  ⟨"29", "Level Cr…", false, []⟩,
  ⟨"290", "Camowen …", false, []⟩,
  ⟨"291", "Royal Ul…", false, []⟩,
  ⟨"292", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"293", "Gas Unde…", false, []⟩,
  ⟨"294", "Medicine…", false, []⟩,
  ⟨"295", "Educatio…", false, []⟩,
  ⟨"296", "Educatio…", false, []⟩,
  ⟨"297", "Temporar…", true, ["Art. 2 c…"]⟩,
  ⟨"298", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Road Rac…", true, []⟩,
  ⟨"3", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Level Cr…", false, []⟩,
  ⟨"300", "Occupati…", false, ["Sch. 2 r…"]⟩,
  ⟨"301", "Durnish …", false, []⟩,
  ⟨"302", "Winetave…", false, []⟩,
  ⟨"303", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"304", "Control …", false, ["Art. 1 a…", "Art. 2 s…", "Art. 6 s…"]⟩,
  ⟨"305", "Control …", false, []⟩,
  ⟨"306", "Domestic…", false, ["- rev. wit…"]⟩,
  ⟨"307", "Temporar…", true, []⟩,
  ⟨"308", "Industri…", false, ["Art. 7 a…", "Art. 8 a…", "Art. 8A …"]⟩,
  ⟨"309", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"31", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"310", "Road Rac…", true, []⟩,
  ⟨"311", "Route B2…", false, []⟩,
  ⟨"312", "Industri…", false, []⟩,
  ⟨"313", "McKnight…", false, []⟩,
  ⟨"314", "Angling …", true, ["- rev. 200…"]⟩,
  ⟨"315", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"316", "Roads (A…", true, ["- rev. 199…"]⟩,
  ⟨"317", "Monagh R…", false, []⟩,
  ⟨"318", "Trunk Ro…", false, []⟩,
  ⟨"319", "Weights …", false, []⟩,
  ⟨"32", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"320", "Weights …", false, []⟩,
  ⟨"321", "Weights …", true, ["- rev. 201…"]⟩,
  ⟨"322", "Measurin…", false, ["- rev. wit…"]⟩,
  ⟨"323", "Educatio…", false, ["Sch. am.…"]⟩,
  ⟨"324", "Educatio…", false, []⟩,
  ⟨"325", "Educatio…", false, ["Art. 2 a…", "Art. 3 r…", "Arts. 4,…"]⟩,
  ⟨"326", "Welfare …", false, []⟩,
  ⟨"327", "Income-R…", false, ["Reg. 2 r…"]⟩,
  ⟨"328", "Social S…", true, ["- rev. SI …"]⟩
]
private def catalogueNumbers : List String := ["279", "28", "280", "281", "282", "283", "285", "286", "29", "291", "292", "293", "295", "296", "297", "298", "3", "30", "300", "303", "304", "305", "306", "308", "309", "31", "312", "314", "315", "316", "319", "320", "321", "322", "323", "324", "325", "326", "327", "328"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
