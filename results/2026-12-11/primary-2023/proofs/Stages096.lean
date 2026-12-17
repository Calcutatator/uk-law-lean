import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/182/477/396"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/416"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/1"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/20"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/40"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/64"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/81"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/97"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/109"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/122"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/133"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/182/477/144"), (some "495/161/323/483/155/492"), (some ⟨2024, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"495/161/323/483/155/492", ⟨2024, 3, 31, by decide +kernel⟩, ⟨["494/160/352/486/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 3, 31, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/182/477/0"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/155"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/270"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/325"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/342"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/363"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/378"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/396"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/416"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/1"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/20"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/40"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/182/477/64"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/81"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/97"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/109"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/122"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/133"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/182/477/144"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/0"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/155"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/270"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/325"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/342"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/193/477/363"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/378"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/396"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/416"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/1"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/20"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/40"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/64"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/81"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/97"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/109"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/122"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/193/477/133"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/144"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/156"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/171"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/182"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/193"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/204"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/0"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/155"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/270"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/325"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/342"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/193/477/363"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/378"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/396"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/416"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/1"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/20"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/40"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/64"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/81"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/97"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/109"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/122"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/193/477/133"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/144"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/156"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/171"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/182"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/193"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/193/477/204"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/204/477/0"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/204/477/155"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/204/477/270"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/204/477/325"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/204/477/342"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/204/477/363"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/204/477/378"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/204/477/396"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/353/487/0"), (some "495/161/236/483/155/433"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/433", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/0"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/155"), (some "495/161/236/483/155/439"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/439", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/155"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/325/270"), (some "495/161/236/483/155/442"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/442", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/325/270", "494/160/353/487/325/325"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/325/325"), (some "495/161/236/483/155/442"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/442", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/325/270", "494/160/353/487/325/325"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/396"), (some "495/161/236/483/155/445"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/445", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/396"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/416"), (some "495/161/236/483/155/448"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/448", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/416"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/1"), (some "495/161/236/483/155/451"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/451", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/20"), (some "495/161/236/483/155/453"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/453", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/20"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "494/160/353/487/40"), (some "495/161/236/483/155/455"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"495/161/236/483/155/455", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["494/160/353/487/40"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
