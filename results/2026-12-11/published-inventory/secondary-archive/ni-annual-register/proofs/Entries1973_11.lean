import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "National…", true, ["- rev. 197…"]⟩,
  ⟨"497", "Legal Ai…", false, []⟩,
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
  ⟨"530", "Medicine…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

