import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/0/430/0"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/149"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/254"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/284"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/305"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/318"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/331"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/347"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/363"), (some "385/153/0/430/17/0"), (some ⟨2014, 1, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/0/430/17/0", ⟨2014, 1, 27, by decide +kernel⟩, ⟨["385/153/0/430/363", "385/153/0/430/17", "385/153/0/430/30"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "385/153/0/430/1"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/17"), (some "385/153/0/430/17/0"), (some ⟨2014, 1, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/0/430/17/0", ⟨2014, 1, 27, by decide +kernel⟩, ⟨["385/153/0/430/363", "385/153/0/430/17", "385/153/0/430/30"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "385/153/0/430/30"), (some "385/153/0/430/17/0"), (some ⟨2014, 1, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/0/430/17/0", ⟨2014, 1, 27, by decide +kernel⟩, ⟨["385/153/0/430/363", "385/153/0/430/17", "385/153/0/430/30"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 27, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/0/429/0"), (some "385/153/0/430/17"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/429/149/422/0"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/429/149/422/149"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/429/149/422/254"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/429/149/422/284"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/429/149/422/305"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/429/149/422/318"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/429/149/422/331"), (some "385/153/0/430/17/149"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/0/430/0"), (some "443/153/104/386/254/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/149"), (some "443/153/104/386/254/388"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/254"), (some "443/153/104/386/149"), (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/254"), (some "443/153/104/386/254/390"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/0/430/284"), (some "443/153/104/386/254/392"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/305"), (some "443/153/104/386/254/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/318"), (some "443/153/104/386/254/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/331"), (some "443/153/104/386/254/398"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/347"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/430/1"), (some "443/153/104/386/254/402"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/429/0"), (some "443/153/104/386/254/388"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/429/149/422/0"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/429/149/422/149"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/429/149/422/254"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/429/149/422/284"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/429/149/422/305"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/0/429/149/422/318"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/0/429/149/422/331"), (some "443/153/104/386/254/400"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/149/430/0"), (some "385/153/149/430/254/149"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/149/430/254/149", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["385/153/149"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "385/153/149/430/149"), (some "385/153/149/430/254/149"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/149/430/254/149", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["385/153/149"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "385/153/149/430/254"), (some "385/153/149/430/254/149"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/149/430/254/149", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["385/153/149"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/0"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/149"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/254"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/284"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/305"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/318"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/331"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/254/430/347"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/363"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/254/430/1"), (some "385/153/254/430/1/0"), (some ⟨2014, 1, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/254/430/1/0", ⟨2014, 1, 28, by decide +kernel⟩, ⟨["385/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 1, 28, by decide +kernel⟩], 1),
  (⟨(some "385/153/284/430/0"), (some "385/153/284/430/148/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/149"), (some "385/153/284/430/148/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/254"), (some "385/153/284/430/148/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/284"), (some "385/153/284/430/148/0"), (some ⟨2014, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/305"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/305"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/318"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/318"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/331"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/284/430/331"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/347"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/347"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/363"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/363"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/1"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/1"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/17"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/17"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/30"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/30"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/49"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/284/430/49"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/61"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/61"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/75"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/75"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/87"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/87"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/102"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/102"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/119"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/119"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/134"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/284/430/134"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/150"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/150"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/176"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/176"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/189"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/189"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/201"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/201"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/214"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/284/430/214"), (some "385/153/284/430/148/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/284/430/229"), (some "443/155/290/386/149"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
