import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"352", "Level Cr…", false, []⟩,
  ⟨"353", "Level Cr…", false, []⟩,
  ⟨"354", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"357", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Temporar…", true, []⟩,
  ⟨"359", "Housing …", false, []⟩,
  ⟨"36", "Road Rac…", true, []⟩,
  ⟨"360", "Angling …", false, []⟩,
  ⟨"361", "Fisherie…", false, []⟩,
  ⟨"362", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"363", "Temporar…", true, []⟩,
  ⟨"364", "Insolven…", false, ["Rules mo…", "Rules re…", "Appl. wi…", "Pt. I-IV…", "Pt. I am…", "Pt. I mo…", "Pt. AI i…", "Pt. II s…", "Pt. IV a…", "Pt. V am…", "Pt. V Ch…", "Pt. VA i…", "Pt. VI a…", "Pt. VIII…", "Pt. VIA …", "Pts. VII…", "Chapter …", "Chapters…", "Rule 0 a…", "Rule 0.2…", "Rule 1 a…", "Rule 1 r…", "Rule 2 a…", "Rule 2 r…", "Rule 3 a…", "Rule 3 r…", "Rule 4 a…", "Rule 4 e…", "Rule 4 r…", "Rule 5 a…", "Rule 5 r…", "Rule 5A …", "Rule 6 a…", "Rule 6 r…", "Rule 6A …", "Rule 7 a…", "Rule 7 m…", "Rule 7 r…", "Rule 8 a…", "Rule 8 r…", "Rule 9 a…", "Rule 9 r…", "Rule 10 …", "Rule 11 …", "Rule 12 …", "Rule 40 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 i…", "Sch. 4 a…", "Section …"]⟩,
  ⟨"365", "Administ…", false, ["Sch. 1 P…", "Sch. 3, …"]⟩,
  ⟨"366", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Insolven…", false, ["- rev. wit…"]⟩,
  ⟨"368", "Insolven…", false, ["- rev. wit…"]⟩,
  ⟨"369", "Companie…", false, []⟩,
  ⟨"37", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 s…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg, 11A…", "Reg. 11B…", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 14A…", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Regs. 27…", "Reg. 27B…", "Sch. 1 r…", "Sch. 3 a…"]⟩,
  ⟨"370", "Temporar…", true, []⟩,
  ⟨"371", "Miscella…", true, ["- rev. 201…"]⟩,
  ⟨"372", "Poultry …", false, []⟩,
  ⟨"373", "Motor Ca…", true, ["- rev. 200…"]⟩,
  ⟨"374", "Financia…", false, []⟩,
  ⟨"375", "Industri…", false, []⟩,
  ⟨"376", "Drainage…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Dogs (Mu…", true, ["- rev. 199…"]⟩,
  ⟨"378", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"379", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"38", "Occupati…", false, ["Regs. 1 …", "Reg. 3 a…", "Reg. 7 a…", "Reg. 8 r…", "Regs. 9 …", "Reg. 12A…"]⟩,
  ⟨"380", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"381", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"382", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"383", "Food Hyg…", true, ["- rev. 199…"]⟩,
  ⟨"384", "Insolven…", false, ["Appl. wi…", "Art. 4 s…"]⟩,
  ⟨"385", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Insolven…", false, ["Art. 2A …", "Art. 3 a…", "Art. 4 i…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"387", "Preferen…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

