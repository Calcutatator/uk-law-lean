import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"352", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Doon Roa…", false, []⟩,
  ⟨"354", "Housing …", false, []⟩,
  ⟨"355", "Social S…", false, ["- rev. 199…"]⟩,
  ⟨"356", "Back Str…", false, []⟩,
  ⟨"357", "Roads (T…", true, []⟩,
  ⟨"358", "Pig Carc…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Former R…", false, []⟩,
  ⟨"36", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"360", "Former C…", false, []⟩,
  ⟨"361", "Homes In…", false, ["- rev. wit…"]⟩,
  ⟨"362", "Strangfo…", false, []⟩,
  ⟨"363", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"364", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"365", "Control …", false, []⟩,
  ⟨"366", "One-Way …", false, []⟩,
  ⟨"367", "Ulster S…", false, []⟩,
  ⟨"368", "Social F…", false, ["Appl. Wi…", "Reg. 1 a…", "Reg. 1A …", "Reg. 2 a…", "Reg. 2 r…", "Regs. 2A…", "Reg. 2A …", "Reg. 2C …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 14A…", "Sch. sub…", "Sch. am.…", "Sch. rev…", "Sch. 2 r…"]⟩,
  ⟨"369", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"37", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"370", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Police A…", true, ["- rev. 199…"]⟩,
  ⟨"372", "Roads (T…", true, []⟩,
  ⟨"373", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"374", "Royal Ul…", false, ["Regs. ap…", "Appl. wi…", "Am. - 20…", "Pt. M re…", "Pt. N in…", "Reg. A2 …", "Reg. A3 …", "Reg. A4 …", "Reg. A7 …", "Reg. A8 …", "Reg. A9 …", "Reg. A10…", "Reg. A11…", "Reg. A12…", "Reg. A13…", "Reg. A14…", "Reg. A15…", "Reg. A16…", "Reg. A17…", "Reg. B1 …", "Reg. B2 …", "Reg. B2A…", "Reg. B3 …", "Reg. B4 …", "Reg. B5 …", "Reg. B6 …", "Reg. B7 …", "Reg. B8 …", "Reg. B9 …", "Reg. B11…", "Reg. B12…", "Reg. C1 …", "Regs. C2…", "Reg. C5 …", "Reg. C6 …", "Reg. 7 a…", "Reg. C8 …", "Reg. C9 …", "Reg. C10…", "Reg. D1 …", "Reg. D2 …", "Reg. D3 …", "Reg. D5 …", "Reg. D6 …", "Reg. E1 …", "Reg. E3 …", "Reg. E3A…", "Reg. E4 …", "Reg. E6 …", "Reg. E7 …", "Reg. E8 …", "Reg. E9 …", "Reg. E10…", "Reg. E11…", "Reg. F1 …", "Reg. F2 …", "Reg. F3 …", "Reg. F6 …", "Reg. F7 …", "Reg. F7A…", "Reg. F8 …", "Reg. F9 …", "Reg. 9 a…", "Reg. F9A…", "Reg. F10…", "Reg. G1 …", "Reg. G2 …", "Reg. G3 …", "Reg. G4 …", "Reg. G5 …", "Reg. G6 …", "Reg. G7 …", "Reg. H1 …", "Reg. H5 …", "Reg. I a…", "Reg. I4 …", "Reg. J1 …", "Reg. J1A…", "Reg. J3A…", "Reg. K1 …", "Reg. K2 …", "Reg. K3 …", "Reg. K4 …", "Reg. K5 …", "Reg. L2 …", "Reg. L4 …", "Reg. N1 …", "Reg. N2 …", "Reg. N3 …", "Reg. N4 …", "Sch. A a…", "Sch. B a…", "Sch. B r…", "Sch. C a…", "Sch. C P…", "Sch. D a…", "Sch. D r…", "Sch. E a…", "Sch. E r…", "Sch. F a…", "Sch. J a…", "Sch. J r…"]⟩,
  ⟨"375", "Royal Ul…", false, ["Reg. 2 a…", "Reg. 3 s…", "Regs. 5,…", "Schs. 3,…"]⟩,
  ⟨"376", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Royal Ul…", false, ["Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"378", "Royal Ul…", false, []⟩,
  ⟨"379", "Royal Ul…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"38", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"380", "Social S…", false, []⟩,
  ⟨"381", "Pigs (Ca…", false, []⟩,
  ⟨"382", "Petroleu…", true, ["- rev. 199…"]⟩,
  ⟨"383", "Nursing …", false, []⟩,
  ⟨"384", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"385", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"386", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"387", "Ardmouli…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

