import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Criminal…", false, []⟩,
  ⟨"54", "Road Rac…", true, []⟩,
  ⟨"55", "Disabili…", false, []⟩,
  ⟨"56", "Northern…", false, []⟩,
  ⟨"57", "Northern…", false, []⟩,
  ⟨"58", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"59", "Dairy Pr…", true, ["- rev. 200…"]⟩,
  ⟨"6", "Dismissa…", false, []⟩,
  ⟨"60", "Occupati…", false, ["Regs. 2,…"]⟩,
  ⟨"61", "Emergenc…", false, ["Art. 2 s…"]⟩,
  ⟨"62", "Northern…", false, ["Art 1 am…", "Art. 5 r…", "Art. 5 a…"]⟩,
  ⟨"63", "Gas Safe…", false, ["Reg. 2 a…"]⟩,
  ⟨"64", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"65", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"66", "Footways…", false, []⟩,
  ⟨"67", "Motor Ve…", false, []⟩,
  ⟨"68", "Administ…", true, ["- rev. 202…"]⟩,
  ⟨"69", "Seed Pot…", false, []⟩,
  ⟨"7", "Collagen…", true, ["- rev. 200…"]⟩,
  ⟨"70", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"71", "Energy (…", false, []⟩,
  ⟨"72", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"73", "Litter (…", false, []⟩,
  ⟨"74", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"75", "Foyle Ar…", false, []⟩,
  ⟨"76", "Marketin…", true, ["- rev. SI …"]⟩,
  ⟨"77", "Route C5…", false, []⟩,
  ⟨"78", "Pharmacy…", false, []⟩,
  ⟨"79", "Guarante…", false, []⟩,
  ⟨"8", "Housing …", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 6 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Regs. 15…", "Regs. 16…", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 26 …", "Reg. 30 …", "Reg. 32 …", "Reg. 33 …", "Reg. 36 …", "Reg. 39 …", "Reg. 44 …", "Sch. 1 a…", "Sch. 1 m…", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…"]⟩,
  ⟨"80", "Social S…", false, []⟩,
  ⟨"81", "Social S…", false, []⟩,
  ⟨"82", "Social S…", false, []⟩,
  ⟨"83", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"84", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"85", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"87", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"89", "Road Tra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

