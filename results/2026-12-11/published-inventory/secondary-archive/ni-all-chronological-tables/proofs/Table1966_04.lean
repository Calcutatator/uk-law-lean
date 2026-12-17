import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"265", "Private …", false, []⟩,
  ⟨"266", "Warble F…", true, ["- expired"]⟩,
  ⟨"267", "Local", true, []⟩,
  ⟨"268", "Northern…", true, ["- expired"]⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Bacon Cu…", false, ["Am. - 19…"]⟩,
  ⟨"270", "Ulster S…", false, []⟩,
  ⟨"271", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"272", "Redundan…", true, ["- rev. 196…"]⟩,
  ⟨"273", "Industri…", false, []⟩,
  ⟨"274", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Industri…", true, ["- spent"]⟩,
  ⟨"276", "County C…", false, ["Am. - 19…", "Rule 1 a…", "Sch. am.…"]⟩,
  ⟨"277", "Magistra…", false, ["Am.- 197…", "Rule 1 a…", "Sch. am.…"]⟩,
  ⟨"278", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Housing …", true, ["- expired"]⟩,
  ⟨"28", "General …", true, ["- rev. 196…"]⟩,
  ⟨"280", "National…", true, ["- spent"]⟩,
  ⟨"281", "National…", true, ["- rev. 198…"]⟩,
  ⟨"282", "Antrim D…", false, []⟩,
  ⟨"283", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"284", "Local Go…", false, []⟩,
  ⟨"285", "Public R…", true, ["- rev. 199…"]⟩,
  ⟨"286", "Census o…", true, ["- expired"]⟩,
  ⟨"287", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Antioxid…", true, ["- rev. 197…"]⟩,
  ⟨"289", "Local", true, []⟩,
  ⟨"29", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"290", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"291", "Maintena…", false, []⟩,
  ⟨"292", "Magistra…", false, ["Rule 3 r…", "Rule 4 s…", "Rule 5 a…", "Rule 7 a…", "Sch. 2 a…"]⟩,
  ⟨"293", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"294", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"295", "General …", true, ["- rev. 198…"]⟩,
  ⟨"296", "General …", true, ["- rev. 197…"]⟩,
  ⟨"297", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"298", "Sugar Co…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Housing …", true, ["- spent"]⟩,
  ⟨"3", "Game Pre…", true, ["- expired"]⟩,
  ⟨"30", "Sugar Be…", false, []⟩,
  ⟨"300", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"301", "Abstract…", false, ["Am. - 19…"]⟩,
  ⟨"302", "Abstract…", true, ["- rev. 199…"]⟩,
  ⟨"303", "Construc…", false, ["Am. - 19…"]⟩,
  ⟨"304", "Factory …", true, ["- rev. 201…"]⟩,
  ⟨"305", "Local", true, []⟩,
  ⟨"306", "Training…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["265", "266", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "29", "291", "292", "293", "294", "295", "296", "297", "298", "299", "30", "300", "301", "302", "303", "304", "306"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
