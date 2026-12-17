import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Educatio…", false, []⟩,
  ⟨"532", "Lincoln …", false, []⟩,
  ⟨"533", "Route A5…", false, []⟩,
  ⟨"534", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"535", "Manual H…", false, ["Reg. 4 a…"]⟩,
  ⟨"536", "Route A5…", false, []⟩,
  ⟨"537", "Weighing…", true, ["- rev. 200…"]⟩,
  ⟨"538", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"539", "Horses (…", false, []⟩,
  ⟨"54", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"540", "Horses (…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 i…"]⟩,
  ⟨"541", "Magistra…", false, []⟩,
  ⟨"542", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"543", "County C…", false, []⟩,
  ⟨"544", "Back Str…", false, []⟩,
  ⟨"545", "Route C6…", false, []⟩,
  ⟨"546", "Medicine…", false, []⟩,
  ⟨"547", "Local Go…", false, ["Rev. in …", "Reg. B1 …", "Reg. B5 …", "Reg. C11…", "Reg. C15…", "Reg. E2 …", "Reg. E4 …", "Reg. E5 …", "Reg. E8 …", "Reg. E10…", "Reg. E11…", "Reg. J2 …", "Reg. J4 …", "Reg. J6 …", "Reg. J7 …", "Reg. J8 …", "Reg. J9 …", "Reg. L5 …", "Sch. 1 a…", "Sch. 2 P…", "Sch. 6 a…", "Sch. 16 …", "Sch. 17 …", "Sch. 19 …", "Sch. 20 …"]⟩,
  ⟨"548", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"549", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"55", "Road Tra…", false, []⟩,
  ⟨"550", "Ballycol…", false, []⟩,
  ⟨"551", "Route UI…", false, []⟩,
  ⟨"552", "Diseases…", false, []⟩,
  ⟨"553", "Route B1…", false, []⟩,
  ⟨"554", "Sylvan S…", false, []⟩,
  ⟨"555", "Level Cr…", false, []⟩,
  ⟨"556", "Level Cr…", false, []⟩,
  ⟨"557", "Social S…", false, []⟩,
  ⟨"558", "Milk Mar…", false, []⟩,
  ⟨"559", "Milk (St…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"560", "Social S…", false, []⟩,
  ⟨"561", "Social S…", false, []⟩,
  ⟨"562", "Social S…", false, []⟩,
  ⟨"563", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"564", "Social S…", false, []⟩,
  ⟨"565", "Farm and…", false, []⟩,
  ⟨"566", "Farm Bus…", false, []⟩,
  ⟨"567", "Compulso…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

