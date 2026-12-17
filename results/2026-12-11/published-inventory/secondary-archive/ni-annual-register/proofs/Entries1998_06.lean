import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"316", "Pharmace…", false, []⟩,
  ⟨"317", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"318", "Trunk Ro…", false, []⟩,
  ⟨"319", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"32", "Medicine…", false, []⟩,
  ⟨"320", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Educatio…", false, []⟩,
  ⟨"322", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"323", "Health a…", false, []⟩,
  ⟨"324", "Social S…", false, ["Reg. 4 r…", "Reg. 8 r…", "Regs. 9 …", "Reg. 12 …"]⟩,
  ⟨"325", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"326", "Social S…", false, []⟩,
  ⟨"327", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"328", "Smoke Co…", false, []⟩,
  ⟨"329", "Sulphur …", false, ["Reg. 3 a…"]⟩,
  ⟨"33", "Meadowva…", false, []⟩,
  ⟨"330", "Births, …", true, ["- rev. 200…"]⟩,
  ⟨"331", "Animals …", false, []⟩,
  ⟨"332", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Teachers…", false, ["Regs. re…", "Regs. mo…", "Pt. F su…", "Pt. I in…", "Reg. B1 …", "Reg. B2A…", "Reg. B3 …", "Reg. B4 …", "Reg. B5 …", "Reg. B7 …", "Reg. C1 …", "Reg. C2 …", "Reg. C2A…", "Regs. C3…", "Reg. C5 …", "Reg. C6 …", "Reg. C7 …", "Reg. C8 …", "Reg. C9 …", "Reg. C10…", "Reg. C11…", "Regs. C1…", "Reg. D1 …", "Reg. D2 …", "Reg. D4 …", "Reg. E1 …", "Reg. E1A…", "Reg. E2 …", "Reg. E3 …", "Reg. E4 …", "Reg. E4A…", "Reg. E5 …", "Reg. E5A…", "Reg. E6 …", "Reg. E7 …", "Reg. E8 …", "Reg. E8A…", "Reg. E9 …", "Reg. E11…", "Reg. E13…", "Reg. E14…", "Reg. E15…", "Reg. 15A…", "Reg. E18…", "Reg. E19…", "Reg. E20…", "Reg. E21…", "Reg. E22…", "Reg. E23…", "Reg. E24…", "Reg. E25…", "Reg. E26…", "Reg. E27…", "Reg. E28…", "Reg. E29…", "Reg. E30…", "Reg. E31…", "Reg. E32…", "Reg. E33…", "Reg. E34…", "Reg. EA1…", "Reg. F1 …", "Reg. F1A…", "Reg. F2 …", "Reg. F3 …", "Reg. F4 …", "Reg. F4A…", "Reg. G1 …", "Reg. G2 …", "Reg. G2.…", "Reg. G3 …", "Reg. G3.…", "Reg. G4 …", "Reg. G5 …", "Reg. G6 …", "Reg. G7 …", "Reg. H1 …", "Reg. H2 …", "Reg. H4A…", "Reg. I02…", "Regs. I3…", "Reg. I4A…", "Reg. I5 …", "Reg. I6 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2A …", "Sch. 3 r…", "Schs. 3,…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 r…", "Sch. 6 a…", "Sch. 8 a…", "Sch. 9 a…", "Sch. 10 …", "Sch. 11 …", "Sch. 12 …"]⟩,
  ⟨"334", "Route B6…", false, []⟩,
  ⟨"335", "Church S…", true, ["- rev. 200…"]⟩,
  ⟨"336", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"337", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"338", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"339", "One-Way …", false, []⟩,
  ⟨"34", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"340", "Roads (S…", false, ["Sch. rev…", "Sch. am.…"]⟩,
  ⟨"341", "Route A2…", false, []⟩,
  ⟨"342", "Back St.…", false, []⟩,
  ⟨"343", "Medicine…", false, []⟩,
  ⟨"344", "Roads (S…", false, []⟩,
  ⟨"345", "Extracti…", true, ["- rev. 201…"]⟩,
  ⟨"346", "Police (…", false, []⟩,
  ⟨"347", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"348", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"349", "Route C6…", false, []⟩,
  ⟨"35", "Willowva…", false, []⟩,
  ⟨"350", "Stanley …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

