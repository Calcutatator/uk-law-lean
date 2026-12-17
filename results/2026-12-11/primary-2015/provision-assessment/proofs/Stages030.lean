import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/305/195"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/198"), (some "311/114/80/302/112"), (some ⟨2015, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/0"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/112"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/147"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/172"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/197"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/212"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/223"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/240"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/256"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/1"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/15"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/26"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/38"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/52"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/69"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/84"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/92"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/99"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/105"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/113"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/129"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/130"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/131"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/134"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/138"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/139"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/140"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/143"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/145"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/148"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/150"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/152"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/157"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/159"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/161"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/163"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/166"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/168"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/171"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/173"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/176"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/180"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/183"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/185"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/187"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/191"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/192"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/193"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/195"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/198"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/199"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/201"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/202"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/204"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/206"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/207"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/208"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/209"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/210"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/213"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/214"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/215"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/216"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/217"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/218"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/219"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/220"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/221"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/222"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/224"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/225"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/228"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/229"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/231"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/233"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/235"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/236"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/238"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/239"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/241"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/243"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/245"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/247"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/248"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/249"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/250"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/251"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/252"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/254"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/257"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/259"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/261"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/262"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/263"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
