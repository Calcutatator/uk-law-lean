import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/0/298/212"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/223"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/240"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/256"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/1"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/15"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/26"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/38"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/52"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/69"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/84"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/92"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/0/298/99"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/105"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/113"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/129"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/130"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/131"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/84"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/92"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/99"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/105"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/113"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/129"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/112/298/130"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/131"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/134"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/138"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/139"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/140"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/143"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/145"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/148"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/152"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/112/298/157"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/147/298/0"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/147/298/112"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/147/298/147"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/147/298/172"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/147/298/197"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/147/298/212"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/147/298/223"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/197/298/0"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/112"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/147"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/172"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/197"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/212"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/197/298/223"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/240"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/256"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/1"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/15"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/26"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/38"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/52"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/69"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/84"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/92"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/99"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/197/298/105"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/197/298/113"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/212/298/26"), (some "311/116/158/275/112/273"), (some ⟨2017, 3, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/38/0"), (some "311/115/4/275/112/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/52"), (some "311/115/4/275/112/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/69"), (some "311/115/4/275/112/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/0"), (some "311/114/95/275/112/280/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/112"), (some "311/114/95/275/112/280/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/147"), (some "311/114/95/275/112/280/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/172"), (some "311/114/95/275/112/280/285"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/212"), (some "311/114/95/275/112/280/285"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/223"), (some "311/114/95/275/112/280/285"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/212/298/240"), (some "311/114/95/275/112/280/286"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/256"), (some "311/114/95/275/112/280/286"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/1"), (some "311/114/95/275/112/280/286"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/15"), (some "311/114/95/275/112/280/287"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/26"), (some "311/114/95/275/112/280/312"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/84"), (some "311/114/95/275/112/280/312"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/92"), (some "311/114/95/275/112/280/313"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/99"), (some "311/114/95/275/112/280/313"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/105"), (some "311/114/95/275/112/280/313"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/113"), (some "311/114/95/275/112/280/313"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/129"), (some "311/114/95/275/112/280/313"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/212/298/130"), (some "311/114/95/275/112/280/313"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/212/298/131"), (some "311/114/95/275/112/280/313"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/0"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/112"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/147"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/172"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/197"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/212"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/223"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/240"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/256"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/240/298/1"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/138"), (some "311/114/272/275/223/277"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
