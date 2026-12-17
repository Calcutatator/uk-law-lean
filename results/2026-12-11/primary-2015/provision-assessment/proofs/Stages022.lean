import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/38/298/138"), (some "295/114/156/275/112/0/277"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/0"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/112"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/147"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/172"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/197"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/212"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/223"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/240"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/256"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/1"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/15"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/52/298/26"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/38"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/52"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/52/298/69"), (some "295/114/149/275/112/0/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/0"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/112"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/147"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/172"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/197"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/212"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/223"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/69/298/0"), (some "295/114/149/275/112/112/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/69/298/172"), (some "295/114/149/275/112/112/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/0"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/112"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/147"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/172"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/197"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/212"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/223"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/240"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/256"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/1"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/15"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/84/298/26"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/38"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/52"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/69"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/84"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/92"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/99"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/105"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/113"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/129"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/130"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/131"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/84/298/134"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/138"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/139"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/140"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/143"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/145"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/148"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/152"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/157"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/159"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/161"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/163"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/84/298/166"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/168"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/171"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/173"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/176"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/180"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/183"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/185"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/187"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/191"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/192"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/84/298/113"), (some "295/116/166/275/112/277"), (some ⟨2017, 2, 9, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/84/298/150"), (some "295/116/166/275/112/278"), (some ⟨2017, 2, 9, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/92/298/52/0"), (some "295/114/149/275/112/0/292/284"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/92/298/105/0"), (some "295/114/149/275/112/0/292/285"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/92/298/105/147"), (some "295/114/149/275/112/0/292/285"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/0"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/112"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/147"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/172"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/197"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/212"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/223"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/240"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/99/298/256"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/1"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/15"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/99/298/26"), (some "295/114/149/275/112/0/293"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/0"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/112"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/147"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/172"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/197"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/212"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/223"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/240"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
