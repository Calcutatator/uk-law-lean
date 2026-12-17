import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"73", "Sheep He…", true, ["- rev. 196…"]⟩,
  ⟨"74", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"75", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "General …", true, ["- rev. SI …"]⟩,
  ⟨"82", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Office a…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"86", "National…", true, ["- rev. 196…"]⟩,
  ⟨"87", "National…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"89", "Shipbuil…", true, ["- spent"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Forestry…", false, []⟩,
  ⟨"91", "Factorie…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Anthrax …", true, ["- rev. 197…"]⟩,
  ⟨"95", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"96", "Silage P…", true, ["- expired"]⟩,
  ⟨"97", "Roads (S…", false, ["Art. 2 r…"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .local, .local] := by decide +kernel

example : compare "72" "73" = .lt := by decide +kernel

