import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Social S…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 2 r…", "Regs. 3 …", "Reg. 15 …", "Regs. 16…", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Regs. 28…", "Schs. 1 …"]⟩,
  ⟨"352", "Agricult…", false, []⟩,
  ⟨"353", "Sheep He…", false, []⟩,
  ⟨"354", "Lands Tr…", false, []⟩,
  ⟨"355", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"356", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"357", "Public S…", false, []⟩,
  ⟨"358", "Diseases…", false, []⟩,
  ⟨"359", "Medicine…", false, ["Am. - 19…", "Art. 3 a…"]⟩,
  ⟨"36", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"360", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"362", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"363", "Business…", false, []⟩,
  ⟨"364", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"365", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"366", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"367", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"368", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"369", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Valuatio…", true, ["- rev. SI …"]⟩,
  ⟨"370", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"372", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"373", "Paper Bo…", false, ["- rev. 197…"]⟩,
  ⟨"374", "Medicine…", true, ["- rev. SI …"]⟩,
  ⟨"375", "Local", true, []⟩,
  ⟨"376", "Local", true, []⟩,
  ⟨"377", "Local", true, []⟩,
  ⟨"378", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"379", "Local", true, []⟩,
  ⟨"38", "Land Reg…", false, []⟩,
  ⟨"380", "Social S…", false, []⟩,
  ⟨"381", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"382", "Heavy Go…", false, ["- rev. 198…"]⟩,
  ⟨"383", "Social S…", false, ["- rev. 197…"]⟩,
  ⟨"384", "Medicine…", false, ["- rev. 198…"]⟩,
  ⟨"385", "Medicine…", false, []⟩,
  ⟨"386", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"387", "Medicine…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

