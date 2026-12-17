import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/0/298/52"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/69"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/84"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/92"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/99"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/105"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/113"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/129"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/130"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/131"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/134"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/138"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/112/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/112/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/112/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/112/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/112/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/112/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/172/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/172/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/172/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/172/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/0"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/112"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/197/298/147"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/172"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/197"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/212"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/223"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/240"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/256"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/1"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/15"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/26"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/38"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/52"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/197/298/69"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/84"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/197/298/92"), (some "311/114/63/275/112/277"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/223"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/240"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/256"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/212/298/1"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/15"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/212/298/26"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/52"), (some "311/116/104/275/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/0"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/112"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/147"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/172"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/197"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/212"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/223"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/240"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/223/298/256"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/1"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/15"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/26"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/38"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/69"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/84"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/92"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/99"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/105"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/113"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/129"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/223/298/130"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/139"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/223/298/140"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/240/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/240/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/240/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/240/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/240/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/240/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/256/298/0"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/112"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/147"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/256/298/172"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/197"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/212"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/223"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/240"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/256"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/1"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/15"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/26"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/38"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/52"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/69"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
