import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/487/325"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/342"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/363"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/378"), (some "494/160/349/487/144/270"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/270", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/349/487/378", "494/160/349/487/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/396"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/487/416"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/1"), (some "494/160/349/487/144/325/433"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/487/20"), (some "494/160/349/487/144/270"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"494/160/349/487/144/270", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/349/487/378", "494/160/349/487/20"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/40"), (some "494/160/349/487/144/325/433"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/487/64"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/487/81"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/97/0"), (some "495/160/52/483/155/433"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/487/97/0"), (some "503/160/38/483/155/433"), (some ⟨2023, 11, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/160/38/483/155/433", ⟨2023, 11, 21, by decide +kernel⟩, ⟨["494/160/349/487/97/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/349/487/97/155"), (some "495/160/52/483/155/433"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "503/160/38/483/155/439"), (some ⟨2023, 11, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/160/38/483/155/439", ⟨2023, 11, 21, by decide +kernel⟩, ⟨["494/160/349/487/97/270/433", "494/160/349/487/97/270/442/458", "494/160/349/487/97/270/445"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨none, (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .targetUnresolved, [], 2),
  (⟨(some "494/160/349/487/97/325"), (some "503/160/38/483/155/442"), (some ⟨2023, 11, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"503/160/38/483/155/442", ⟨2023, 11, 21, by decide +kernel⟩, ⟨["494/160/349/487/97/325"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/349/487/109"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/133"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/144"), (some "494/160/349/487/144/0/439"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/439", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/487/156"), (some "494/160/349/487/144/0/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/349/487/144/0/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/349/487/0", "494/160/349/487/155", "494/160/349/487/270", "494/160/349/487/325", "494/160/349/487/342", "494/160/349/487/363", "494/160/349/487/416", "494/160/349/487/81", "494/160/349/487/97/270/439", "494/160/349/487/97/270/442/457", "494/160/349/487/109", "494/160/349/487/122/0/433", "494/160/349/487/122/155", "494/160/349/487/122/270", "494/160/349/487/122/325", "494/160/349/487/122/342", "494/160/349/487/122/363", "494/160/349/487/122/378", "494/160/349/487/122/396", "494/160/349/487/122/416", "494/160/349/487/122/1", "494/160/349/487/133", "494/160/349/487/156"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/349/486/477/353"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/355"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/358"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/486/477/362"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/364"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/365"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/366"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/368"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/369"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/370"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/372"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/373"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/375"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/377"), (some "495/160/52/483/155/439"), (some ⟨2023, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/0"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/486/477/155"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/270"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/325"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/342"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/363"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/378"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/396"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/416"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/1"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/20"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/40"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/64"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/486/477/81"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/97"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/109"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/122"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/133"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/144"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/156"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/171"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/182"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/193"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/204"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/215"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/486/477/226"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/237"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/248"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/259"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/271"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/282"), (some "494/160/349/487/144/0/442"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/349/486/477/324"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/326"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/336"), (some "494/160/349/487/144/325/439"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/340"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/343"), (some "494/160/349/487/144/325/439"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/349"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/486/477/293"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/304"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/312"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/316"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/317"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/319"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/322"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/327"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/328"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/329"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/333"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/334"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/349/486/477/337"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/339"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/345"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/346"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/351"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/352"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/353"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/355"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/358"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/362"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/364"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/349/486/477/365"), (some "494/160/349/487/144/363"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
