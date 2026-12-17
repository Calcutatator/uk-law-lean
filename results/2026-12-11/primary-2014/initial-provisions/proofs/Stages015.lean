import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/305/429/149/422/318"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/331"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/347"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/363/149/388"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/1"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/17"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/30"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/49"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/61"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/75"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/87"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/102"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/305/429/149/422/119"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/134"), none, (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/189"), (some "431/153/32/386/149/392"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/201"), (some "431/153/32/386/149/394"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/242"), (some "431/153/32/386/149/396"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/262"), (some "431/153/32/386/149/398"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/284/347"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/284/363"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/284/1"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/318"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/363"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/1"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/305/430/17/305"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/17/318"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "387/153/305/430/61/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/61/149"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/102"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/119/149/383"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/176"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/214/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/214/49"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/214/75"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/229"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/305/430/247"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/251"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/255"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/263"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/0/422/0/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/0/422/0/284"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/0"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/331"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/363/149/388"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/75"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/429/149/422/102"), none, (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/331"), (some "431/153/32/386/149/383"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/305/430/134"), (some "431/153/32/386/149/388"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/305/430/150"), (some "431/153/32/386/149/390"), (some ⟨2014, 5, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/149"), (some "431/155/234/386/254/254/383"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/254"), (some "431/155/234/386/254/254/383"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/305"), (some "431/155/234/386/254/284"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/318"), (some "431/155/234/386/254/284"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/331"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/347"), (some "431/155/234/386/254/0/388"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/363"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/1"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/17"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/30"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/347/430/49"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/61"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/75"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/87"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/102"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/119"), (some "431/155/234/386/254/0/383"), (some ⟨2016, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/368"), (some "431/155/234/386/254/149/383"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/0"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/149"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/254"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/284"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/305"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/347/429/0/422/318"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/331"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/347"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/363"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/1"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/17"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/30"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/49"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/61"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/75"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/87"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/102"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/347/429/0/422/119"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/0/422/134"), (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "431/155/234/386/254/254/388"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "387/153/347/429/305/422/254/254"), (some "431/155/234/386/254/149/388"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/305/422/284/149"), (some "431/155/234/386/254/254/390"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/305/422/284/254"), (some "431/155/234/386/254/254/390"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/305/422/305/254"), (some "431/155/234/386/254/254/390"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/305/422/363"), (some "431/155/234/386/254/254/390"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/305/422/17/149"), (some "431/155/234/386/254/254/390"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/305/422/17/254"), (some "431/155/234/386/254/254/390"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/429/305/422/17/284"), (some "431/155/234/386/254/254/390"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/347/430/134"), (some "431/155/319/386/149/383/402"), (some ⟨2016, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
