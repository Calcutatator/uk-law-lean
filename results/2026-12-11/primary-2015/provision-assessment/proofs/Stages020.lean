import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/304/0/298/112/0"), (some "295/114/250/275/147/112/277"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/197"), (some "295/114/250/275/147/112/277"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/147/0"), (some "295/114/250/275/147/112/278"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "295/114/250/275/147/112/279"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "295/114/250/275/147/112/280"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "295/114/250/275/147/112/281"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "295/114/250/275/147/112/282"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "294/114/0/304/0/298/240/277"), (some "295/114/250/275/147/112/283"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/112"), none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/147"), none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/172"), none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/147/112"), none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/304/0/298/147/147"), none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/147/172"), none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/147/197"), none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨none, (some "295/114/250/275/172/112/273"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "294/114/0/304/0/298/0/112/277/285"), (some "295/114/250/275/172/112/273"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/0/147/277"), (some "295/114/250/275/172/112/273"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/212"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/223"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/240"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/256"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/1"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/304/0/298/112/15"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/26"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/38"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/52"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/69"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/84"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/92"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/99"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/105"), (some "295/114/250/275/172/112/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "295/114/250/275/172/112/278"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "294/114/0/304/0/298/197/112"), (some "295/114/250/275/172/112/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/197/147"), (some "295/114/250/275/172/112/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/304/0/298/197/172"), (some "295/114/250/275/172/112/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/212/212/273"), (some "295/114/250/275/172/112/280"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/212/212/278"), (some "295/114/250/275/172/112/280"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/212/212/280"), (some "295/114/250/275/172/112/280"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/223/278"), (some "295/114/250/275/172/112/281"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/240/273"), (some "295/114/250/275/172/112/282"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/112"), none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/147"), none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/112/172"), none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/147/112"), none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/147/147"), none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/147/172"), none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/304/0/298/147/197"), none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "294/114/0/304/112"), (some "295/114/250/275/147/147"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/112"), (some "295/114/250/275/172/147"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/0"), (some "295/114/250/275/147/0/273"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/112"), (some "295/114/250/275/147/0/277"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/147"), (some "295/114/250/275/147/0/278"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/197"), (some "295/114/250/275/147/0/279"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/212"), (some "295/114/250/275/147/0/280"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/240"), (some "295/114/250/275/147/0/281"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/256"), (some "295/114/250/275/147/0/282"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/1"), (some "295/114/250/275/147/0/283"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/305/15"), (some "295/114/250/275/147/0/284"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/26/0"), (some "295/114/250/275/147/0/289"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/26/112"), (some "295/114/250/275/147/0/289"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/305/15"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/305/15"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/0"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/112"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/147"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/172"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/197"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/212"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/223"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/112/304/147/298/240"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/256"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/1"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/15"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/26"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/38"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/52"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/69"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/84"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/92"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/99"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/105"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/112/304/147/298/113"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/129"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/130"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/131"), (some "295/115/214/275/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/0"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/112"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/147"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/172"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/197"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/212"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/223"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/240"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
