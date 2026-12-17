import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Street W…", false, []⟩,
  ⟨"389", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"39", "Trade Un…", false, []⟩,
  ⟨"390", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"391", "Farm Sub…", false, ["Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"392", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"393", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"394", "Drainage…", true, ["- rev. 200…"]⟩,
  ⟨"395", "Local Go…", false, ["Art. 2 s…", "Sch. 1 s…", "Sch. 2 i…"]⟩,
  ⟨"396", "Police (…", false, []⟩,
  ⟨"397", "Foyle Ar…", false, ["Sch. sub…", "Reg. 2 a…", "Reg. 3 s…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…"]⟩,
  ⟨"398", "Communit…", false, []⟩,
  ⟨"399", "Food Pro…", false, []⟩,
  ⟨"4", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"40", "Waste an…", false, []⟩,
  ⟨"400", "Rehabili…", false, []⟩,
  ⟨"401", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"402", "Motor Ve…", false, []⟩,
  ⟨"403", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"404", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"405", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"406", "Income S…", false, []⟩,
  ⟨"407", "Food Pro…", false, []⟩,
  ⟨"408", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"409", "Street W…", true, ["- rev. 200…"]⟩,
  ⟨"41", "Social S…", false, ["Art. 18 …"]⟩,
  ⟨"410", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"411", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"412", "Occupati…", false, []⟩,
  ⟨"413", "Street W…", false, []⟩,
  ⟨"414", "Gaming (…", false, ["Art. 4 r…"]⟩,
  ⟨"415", "Gaming (…", true, ["- rev. 200…"]⟩,
  ⟨"416", "Social S…", false, []⟩,
  ⟨"417", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Control …", false, []⟩,
  ⟨"419", "Misc. Fo…", false, ["- rev. 200…"]⟩,
  ⟨"42", "Guarante…", false, []⟩,
  ⟨"420", "Social S…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"421", "Fair Emp…", false, ["- rev. 200…"]⟩,
  ⟨"422", "Biocidal…", false, ["Regs. ap…", "Regs. re…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3A …", "Regs. 4 …", "Reg. 8 a…", "Regs. 9,…", "Regs. 13…", "Regs. 14…", "Reg. 15A…", "Regs. 16…", "Reg. 23 …", "Reg. 24 …", "Reg. 37 …", "Reg. 39 …", "Reg. 39A…", "Sch. 2 r…", "Sch. 2 a…", "Sch. 4 a…", "Sch. 5A …", "Sch. 6 a…", "Sch. 7 a…", "Sch. 11 …", "Sch. 11A…", "Sch. 12 …", "Sch. 10 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

