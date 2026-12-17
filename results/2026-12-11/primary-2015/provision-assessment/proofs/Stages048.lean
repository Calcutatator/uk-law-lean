import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/0/298/139"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/105"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/113"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/129"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/130"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/84/273"), (some "311/114/43/302/172"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/92"), (some "311/114/43/302/172"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/0"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/112"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/147"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/172"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/197"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/112/298/212"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/223"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/240"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/256"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/1"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/15"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/26"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/38"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/52"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/69"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/84/277"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/84/278"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/112/298/84/279"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/84/280"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/99"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/105"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/112/298/113"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/0"), none, (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/112"), (some "311/114/125/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/147"), (some "311/114/125/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/212"), (some "311/114/125/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/240"), (some "311/114/125/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/256"), (some "311/114/125/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/147/298/1"), (some "311/114/125/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/15"), (some "311/114/125/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/172"), (some "311/114/125/302/197/277"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/197"), (some "311/114/125/302/197/277"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/223"), (some "311/114/125/302/197/277"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/147/298/0"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/112"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/147"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/172"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/197"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/212"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/223"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/147/298/240"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/256"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/1"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/147/298/15"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/197/298/0"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/112"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/147"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/172"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/197"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/212"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/223"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/240"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/197/298/256"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/1"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/15"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/26"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/38"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/52"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/69"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/84"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/92"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/99"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/105"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/113"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/197/298/129"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/130"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/131"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/134"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/138"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/139"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/140"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/143"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/145"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/148"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/150"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/152"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/197/298/157"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/159"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/197/298/161"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/0"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/112"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/147"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/172"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/197"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/212"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/223"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/240"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/212/298/256"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
