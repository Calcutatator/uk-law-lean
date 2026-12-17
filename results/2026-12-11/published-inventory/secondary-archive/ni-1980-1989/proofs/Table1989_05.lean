import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Former R…", false, []⟩,
  ⟨"333", "Former R…", false, []⟩,
  ⟨"334", "Former R…", false, []⟩,
  ⟨"335", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Industri…", false, []⟩,
  ⟨"337", "Industri…", false, []⟩,
  ⟨"338", "Criminal…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"339", "Route B6…", false, []⟩,
  ⟨"34", "Californ…", false, []⟩,
  ⟨"340", "Route DR…", false, []⟩,
  ⟨"341", "Companie…", false, []⟩,
  ⟨"342", "Roads (T…", true, []⟩,
  ⟨"343", "Rules of…", false, []⟩,
  ⟨"344", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"345", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"346", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"347", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"348", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"349", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Knockwoo…", false, []⟩,
  ⟨"350", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"351", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"352", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Social S…", false, []⟩,
  ⟨"354", "Occupati…", false, []⟩,
  ⟨"355", "Industri…", false, []⟩,
  ⟨"356", "Social S…", false, []⟩,
  ⟨"357", "Water (T…", false, []⟩,
  ⟨"358", "Roads (T…", true, []⟩,
  ⟨"359", "Roads (T…", true, []⟩,
  ⟨"36", "Former R…", false, []⟩,
  ⟨"360", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"361", "Former R…", false, []⟩,
  ⟨"362", "General …", true, ["- rev. 199…"]⟩,
  ⟨"363", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"364", "Social S…", false, ["Regs. 3 …"]⟩,
  ⟨"365", "Income S…", false, ["Reg. 3 r…", "Regs. 4,…", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"366", "Family C…", false, []⟩,
  ⟨"367", "Loughmon…", false, []⟩,
  ⟨"368", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"369", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"37", "Springhi…", false, []⟩,
  ⟨"370", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"371", "Income S…", false, []⟩,
  ⟨"372", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"373", "Social S…", false, ["Reg. 5 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"374", "Drumgor …", false, []⟩,
  ⟨"375", "Trunk Ro…", false, []⟩,
  ⟨"376", "One-Way …", false, []⟩,
  ⟨"377", "Roads (T…", true, []⟩,
  ⟨"378", "Trunk Ro…", false, []⟩,
  ⟨"379", "Caulside…", false, []⟩,
  ⟨"38", "Farm and…", false, ["Art. 2 a…", "Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Art. 7 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"380", "Harbour …", false, []⟩,
  ⟨"381", "Social S…", false, ["Reg. 3 r…", "Reg. 4 a…"]⟩,
  ⟨"382", "One-Way …", true, ["- rev. 200…", "District…"]⟩,
  ⟨"383", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"384", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"385", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Export o…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["335", "336", "337", "338", "341", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "360", "362", "363", "364", "365", "366", "368", "369", "370", "371", "372", "373", "376", "38", "380", "381", "382", "383", "384", "385", "386"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
