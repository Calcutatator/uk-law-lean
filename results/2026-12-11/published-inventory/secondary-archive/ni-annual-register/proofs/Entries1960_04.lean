import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"49", "Pharmace…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"52", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"53", "Nurses (…", true, ["- spent"]⟩,
  ⟨"54", "Coroners…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"57", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"58", "Poultry …", true, ["- supersed…"]⟩,
  ⟨"59", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"6", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Erne Dra…", true, ["- spent"]⟩,
  ⟨"61", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"62", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"63", "Accredit…", false, []⟩,
  ⟨"64", "Factorie…", true, ["- spent"]⟩,
  ⟨"65", "Engineer…", true, ["- rev. 199…"]⟩,
  ⟨"66", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Family A…", true, ["- rev. 198…"]⟩,
  ⟨"68", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Food and…", true, ["- spent"]⟩,
  ⟨"7", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Ice-Crea…", true, ["- rev. 196…"]⟩,
  ⟨"71", "Food and…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Public A…", false, []⟩,
  ⟨"73", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"74", "No Detai…", true, []⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "National…", true, ["- rev. 196…"]⟩,
  ⟨"77", "National…", true, ["- rev. 196…"]⟩,
  ⟨"78", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Nurses a…", true, ["- spent"]⟩,
  ⟨"80", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"81", "Registry…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"83", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"84", "Educatio…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "48" "49" = .lt := by decide +kernel

