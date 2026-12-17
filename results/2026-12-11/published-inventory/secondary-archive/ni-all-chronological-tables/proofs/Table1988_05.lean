import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"323", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"324", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Statutor…", false, []⟩,
  ⟨"326", "Social S…", false, ["Reg. 2 r…", "Reg. 4 s…"]⟩,
  ⟨"327", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"328", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"329", "Housing …", false, []⟩,
  ⟨"33", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"330", "Drumgor …", false, []⟩,
  ⟨"331", "St. Andr…", false, []⟩,
  ⟨"332", "Erskine …", false, []⟩,
  ⟨"333", "Roads (T…", true, []⟩,
  ⟨"334", "Roads (T…", true, []⟩,
  ⟨"335", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Benview …", false, []⟩,
  ⟨"337", "Highpark…", false, []⟩,
  ⟨"338", "Bankmore…", false, []⟩,
  ⟨"339", "Artifici…", false, ["Saved - …", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 5 a…", "Regs. 6,…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Regs. 10…", "Reg.16 a…", "Reg. 62 …"]⟩,
  ⟨"34", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"340", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"341", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"342", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Livestoc…", true, ["- rev. 200…"]⟩,
  ⟨"344", "Roads (A…", true, ["- rev. SI …"]⟩,
  ⟨"345", "Roads (T…", true, []⟩,
  ⟨"346", "Roads (T…", true, []⟩,
  ⟨"347", "Roads (T…", true, []⟩,
  ⟨"348", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Home Pur…", false, []⟩,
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
  ⟨"374", "Royal Ul…", false, ["Regs. ap…", "Appl. wi…", "Am. - 20…", "Pt. M re…", "Pt. N in…", "Reg. A2 …", "Reg. A3 …", "Reg. A4 …", "Reg. A7 …", "Reg. A8 …", "Reg. A9 …", "Reg. A10…", "Reg. A11…", "Reg. A12…", "Reg. A13…", "Reg. A14…", "Reg. A15…", "Reg. A16…", "Reg. A17…", "Reg. B1 …", "Reg. B2 …", "Reg. B2A…", "Reg. B3 …", "Reg. B4 …", "Reg. B5 …", "Reg. B6 …", "Reg. B7 …", "Reg. B8 …", "Reg. B9 …", "Reg. B11…", "Reg. B12…", "Reg. C1 …", "Regs. C2…", "Reg. C5 …", "Reg. C6 …", "Reg. 7 a…", "Reg. C8 …", "Reg. C9 …", "Reg. C10…", "Reg. D1 …", "Reg. D2 …", "Reg. D3 …", "Reg. D5 …", "Reg. D6 …", "Reg. E1 …", "Reg. E3 …", "Reg. E3A…", "Reg. E4 …", "Reg. E6 …", "Reg. E7 …", "Reg. E8 …", "Reg. E9 …", "Reg. E10…", "Reg. E11…", "Reg. F1 …", "Reg. F2 …", "Reg. F3 …", "Reg. F6 …", "Reg. F7 …", "Reg. F7A…", "Reg. F8 …", "Reg. F9 …", "Reg. 9 a…", "Reg. F9A…", "Reg. F10…", "Reg. G1 …", "Reg. G2 …", "Reg. G3 …", "Reg. G4 …", "Reg. G5 …", "Reg. G6 …", "Reg. G7 …", "Reg. H1 …", "Reg. H5 …", "Reg. I a…", "Reg. I4 …", "Reg. J1 …", "Reg. J1A…", "Reg. J3A…", "Reg. K1 …", "Reg. K2 …", "Reg. K3 …", "Reg. K4 …", "Reg. K5 …", "Reg. L2 …", "Reg. L4 …", "Reg. N1 …", "Reg. N2 …", "Reg. N3 …", "Reg. N4 …", "Sch. A a…", "Sch. B a…", "Sch. B r…", "Sch. C a…", "Sch. C P…", "Sch. D a…", "Sch. D r…", "Sch. E a…", "Sch. E r…", "Sch. F a…", "Sch. J a…", "Sch. J r…"]⟩
]
private def catalogueNumbers : List String := ["323", "324", "325", "326", "327", "328", "329", "33", "335", "339", "34", "340", "341", "342", "343", "344", "348", "349", "35", "350", "351", "352", "354", "355", "358", "36", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "373", "374"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
