import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/48"), (some "443/155/5/386/149/284"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/48"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/50"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/50"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/51"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "443/158/313/386/149"), (some ⟨2019, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "443/155/5/386/149/305"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "385/153/331/430/51/284/390"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/52"), (some "385/153/331/430/67/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/53"), (some "385/153/331/430/67/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/54"), (some "385/153/331/430/67/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/55"), (some "385/153/331/430/67/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/56"), (some "385/153/331/430/67/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/58"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/58"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/59"), (some "443/155/5/386/149/318"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/59"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/60"), (some "443/154/167/386/149"), (some ⟨2015, 12, 16, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/60"), (some "443/154/167/386/149"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/60"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/62"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/62"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/63"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/63"), (some "385/153/331/430/67/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/64"), (some "385/153/331/430/67/0/383"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/331/430/67/0/383", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["385/153/331/430/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "385/153/331/430/65"), (some "385/153/331/430/67/0/388"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/331/430/67/0/388", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["385/153/331/430/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "385/153/331/430/66"), (some "385/153/331/430/67/149"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/67"), (some "385/153/331/430/67/0/390"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/331/430/67/0/390", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["385/153/331/430/67"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "385/153/331/430/68"), (some "385/153/331/430/67/0/392"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/331/430/67/0/392", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["385/153/331/430/68"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 17, by decide +kernel⟩], 1),
  (⟨(some "385/153/331/429/0/422/0"), (some "443/154/126/386/149/392"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/0/422/149"), (some "443/154/126/386/149/392"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/0/422/254"), (some "443/154/126/386/149/392"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/0/422/284"), (some "443/154/126/386/149/392"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/0/422/305"), (some "443/154/126/386/149/392"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/0/422/0"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/0/422/149"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/429/0/422/254"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/0/422/284"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/0/422/305"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/149/422/0"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/149/422/149"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/149/422/254"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/149/422/0"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/149/422/0"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/149/422/149"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/149/422/254"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/251"), (some "443/154/167/386/149"), (some ⟨2015, 12, 16, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/251"), (some "443/154/167/386/149"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/429/254/422/0"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/149"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/254"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/284"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/305"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/318"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/331"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/347"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/363"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/1"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/17"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/30"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/429/254/422/49"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/61"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/75"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/87"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/102"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/119"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/134"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/150"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/176"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/189"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/201"), (some "443/154/281/386/149/400"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/214"), (some "443/154/281/386/149/400"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/429/254/422/229"), (some "443/154/281/386/149/400"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/237"), (some "443/154/281/386/149/400"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/242"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/247"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/255"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/429/254/422/0"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/149"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/254"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/284"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/305"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/318"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/331"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/429/254/422/347"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/363"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/1"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/17"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/30"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/49"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/61"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/75"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/87"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/102"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/119"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/429/254/422/134"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
