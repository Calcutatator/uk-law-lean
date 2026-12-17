import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"274", "Electric…", false, []⟩,
  ⟨"275", "Trade Sc…", true, ["- spent"]⟩,
  ⟨"276", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"277", "Road Veh…", false, ["- rev. wit…"]⟩,
  ⟨"278", "Adoption…", false, []⟩,
  ⟨"279", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"28", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Firearms…", false, []⟩,
  ⟨"281", "Civil Au…", true, ["- spent"]⟩,
  ⟨"282", "National…", true, ["- rev. 197…"]⟩,
  ⟨"283", "National…", true, ["- rev. 197…"]⟩,
  ⟨"284", "Local", true, []⟩,
  ⟨"285", "Industri…", true, ["- spent"]⟩,
  ⟨"286", "Local", true, []⟩,
  ⟨"287", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"288", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Dogs and…", true, ["- rev. 197…"]⟩,
  ⟨"29", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"290", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Health S…", true, ["- spent"]⟩,
  ⟨"292", "Pager Bo…", true, ["- rev. 197…"]⟩,
  ⟨"293", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"294", "National…", false, []⟩,
  ⟨"295", "Ministry…", true, ["- spent"]⟩,
  ⟨"296", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"297", "Lands Tr…", true, ["- spent"]⟩,
  ⟨"298", "Health S…", true, ["- spent"]⟩,
  ⟨"299", "Anthrax …", false, ["Art. 3 a…", "Art. 5 s…", "Art. 9 a…"]⟩,
  ⟨"3", "Treatmen…", false, []⟩,
  ⟨"30", "Firearms…", true, ["- spent"]⟩,
  ⟨"300", "Magistra…", false, ["Am.- 197…", "Rule 2 a…"]⟩,
  ⟨"301", "Quarries…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Local", true, []⟩,
  ⟨"303", "Adoption…", true, ["- rev. 198…"]⟩,
  ⟨"304", "Movement…", true, ["- rev. 198…"]⟩,
  ⟨"305", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"306", "Legal Ai…", false, []⟩,
  ⟨"307", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"308", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"309", "Grand Ju…", false, []⟩,
  ⟨"31", "Firearms…", true, ["- rev. 199…"]⟩,
  ⟨"310", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"311", "Local", true, []⟩,
  ⟨"312", "Civil Au…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["274", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "285", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "303", "304", "305", "306", "307", "308", "309", "31", "310", "312"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
