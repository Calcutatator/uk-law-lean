import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"498", "Legal Ai…", false, []⟩,
  ⟨"499", "Assistan…", false, []⟩,
  ⟨"5", "Roads (S…", false, ["Am. - 19…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 r…", "Sch. 5 a…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"500", "Assistan…", false, ["- rev. wit…"]⟩,
  ⟨"501", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"502", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"503", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"504", "Departme…", false, ["Am. - SI…"]⟩,
  ⟨"505", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"506", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"507", "Insuranc…", true, ["- rev. 198…"]⟩,
  ⟨"508", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"509", "Housing …", false, []⟩,
  ⟨"51", "Local Go…", false, []⟩,
  ⟨"510", "Housing …", false, []⟩,
  ⟨"511", "Housing …", false, []⟩,
  ⟨"512", "Housing …", false, []⟩,
  ⟨"513", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"514", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"515", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"516", "Local", true, []⟩,
  ⟨"517", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"518", "Local", true, []⟩,
  ⟨"519", "Health a…", false, []⟩,
  ⟨"52", "Swine Ve…", true, ["- rev. 200…"]⟩,
  ⟨"520", "Medicine…", true, ["- spent"]⟩,
  ⟨"521", "No Detai…", true, []⟩,
  ⟨"522", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"523", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"524", "Local", true, []⟩,
  ⟨"525", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"526", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"527", "Police A…", false, []⟩,
  ⟨"528", "Petroleu…", false, ["Sch. am.…"]⟩,
  ⟨"529", "Medicine…", false, []⟩,
  ⟨"53", "Public S…", true, ["- rev. 197…"]⟩,
  ⟨"530", "Medicine…", false, []⟩,
  ⟨"531", "Medicine…", true, ["- spent"]⟩,
  ⟨"532", "Local", true, []⟩,
  ⟨"533", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"534", "Magistra…", false, []⟩,
  ⟨"535", "Recreati…", true, ["- spent"]⟩,
  ⟨"536", "Medicine…", false, []⟩,
  ⟨"537", "Medicine…", false, []⟩,
  ⟨"54", "Skimmed …", true, ["- rev. 197…"]⟩,
  ⟨"55", "Criminal…", true, ["- spent"]⟩,
  ⟨"56", "Transfer…", false, []⟩,
  ⟨"57", "County C…", false, []⟩,
  ⟨"58", "81/2 % U…", false, ["- rev. wit…"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"60", "Local Go…", false, []⟩,
  ⟨"61", "Increase…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["498", "499", "5", "500", "501", "502", "503", "504", "505", "506", "507", "508", "509", "51", "510", "511", "512", "515", "517", "519", "52", "522", "523", "525", "526", "527", "528", "53", "533", "534", "535", "537", "54", "55", "56", "57", "58", "6", "60", "61"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
