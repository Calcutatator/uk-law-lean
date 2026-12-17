import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/304/240/298/0"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/112"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/147"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/172"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/197"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/212"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/223"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/240"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/256"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/1"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/15"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/26"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/304/240/298/38"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/52"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/69"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/84"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/92"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/99"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/105"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/113"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/129"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/130"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/131"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/134"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/304/240/298/138"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/139"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/140"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/143"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/145"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/148"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/150"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/152"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/157"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/159"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/161"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/163"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/304/240/298/166"), (some "311/114/86/275/147/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/26"), (some "311/114/82/275/147/273"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/99"), (some "311/114/82/275/147/277"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/113"), (some "311/114/82/275/147/278"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/129"), (some "311/114/82/275/147/278"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/130"), (some "311/114/82/275/147/278"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/143"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/145"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/148"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/150"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/152"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/157"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/304/240/298/159"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/240/298/161"), (some "311/114/82/275/147/279"), (some ⟨2015, 8, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/256/298/0"), (some "316/114/107/275/147"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/256/298/112"), (some "316/114/107/275/147"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/256/298/147"), (some "316/114/107/275/147"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/256/298/172"), (some "316/114/107/275/147"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/256/298/197"), (some "316/114/107/275/147"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/256/298/212"), (some "316/114/107/275/147"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/304/256/298/0"), (some "311/114/267/275/112/278"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/267/275/112/278", ⟨2015, 5, 27, by decide +kernel⟩, ⟨["310/114/69/304/256"], []⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/69/304/256/298/112"), (some "311/114/267/275/112/278"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/267/275/112/278", ⟨2015, 5, 27, by decide +kernel⟩, ⟨["310/114/69/304/256"], []⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/69/304/256/298/147"), (some "311/114/267/275/112/278"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/267/275/112/278", ⟨2015, 5, 27, by decide +kernel⟩, ⟨["310/114/69/304/256"], []⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/69/304/256/298/172"), (some "311/114/267/275/112/278"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/267/275/112/278", ⟨2015, 5, 27, by decide +kernel⟩, ⟨["310/114/69/304/256"], []⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/304/256/298/197"), (some "311/114/267/275/112/278"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/267/275/112/278", ⟨2015, 5, 27, by decide +kernel⟩, ⟨["310/114/69/304/256"], []⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/69/304/256/298/212"), (some "311/114/267/275/112/278"), (some ⟨2015, 5, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/267/275/112/278", ⟨2015, 5, 27, by decide +kernel⟩, ⟨["310/114/69/304/256"], []⟩, (some [.england]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/69/305/0"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/112"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/147"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/172"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/197"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/212"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/223"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/240"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/256"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/69/305/1"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/69/305/15"), (some "311/114/86/275/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/305/112"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/305/147"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/305/172"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/305/197"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/304/298/0"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/304/298/112"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/304/298/147"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/304/298/172"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/304/298/197"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/304/298/212"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/92/305/0"), (some "311/115/19/302/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/105/305/0"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/305/112"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/305/147"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/0"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/112"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/147"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/172"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/197"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/212"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/223"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/240"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/256"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
