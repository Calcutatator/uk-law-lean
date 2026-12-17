import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/264"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/266"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/268"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/269"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/270"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/2"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/3"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/5"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/8"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/9"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/10"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/11"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/12"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/13"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/14"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/16"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/17"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/18"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/19"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/20"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/21"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/22"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/23"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/24"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/25"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/27"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/28"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/30"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/31"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/32"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/33"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/34"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/35"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/36"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/37"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/39"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/40"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/41"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/44"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/46"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/47"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/48"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/49"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/50"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/51"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/53"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/55"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/56"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/0/298/58"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/60"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/61"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/62"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/65"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/67"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/68"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/70"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/71"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/72"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/0/298/73"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/112/298/0"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/112/298/112"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/112/298/147"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/112/298/172"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/112/298/197"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/112/298/212"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/0"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/112"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/147"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/172"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/197"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/212"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/223"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/147/298/240"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/256"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/1"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/15"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/147/298/26"), (some "311/114/194/302/112/273"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/304/197/298/0"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/112"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/147"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/172"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/197"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/212"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/223"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/304/197/298/240"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/256"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/1"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/15"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/26"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/38"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/52"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/69"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/84"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/92"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/99"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/304/197/298/105"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
