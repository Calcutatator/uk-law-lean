import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/17/430/309/254"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/430/314"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/429/0"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/429/254/422/0"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/429/254/422/149"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/429/254/422/268"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/429/254/422/269/400"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/429/254/422/280"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/17/429/284"), none, (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/254"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/284"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/305"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/30/430/318"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/331"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/347/0"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/347/284"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/347/305"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/347/149"), (some "431/155/255/386/284"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/347/254"), (some "431/155/255/386/284"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/363"), (some "431/155/255/386/284"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/17"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/30"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/61"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/30/430/75/305/388/404"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/87"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/102"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/119"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/134"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/176"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/189"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/201"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/214"), (some "431/155/255/386/284"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/229"), (some "431/155/255/386/284"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/242"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/247"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/30/430/255"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/258"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/262"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/263"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/268"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/269"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/272"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/276"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/280"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/282"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/285"), (some "431/155/255/386/254"), (some ⟨2016, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/1"), (some "431/154/289/386/254"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/30/430/49"), (some "431/154/289/386/254"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/150"), (some "431/154/289/386/254"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/237"), (some "431/154/289/386/254"), (some ⟨2016, 1, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/0"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/149"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/75/305/388/404"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/75/331"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/430/251"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/0"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/149"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/254"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/284"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/30/429/422/305"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/318"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/331"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/347"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/363"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/1"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/17"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/30"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/49"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/61"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/75"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/87"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/30/429/422/102"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/119"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/134"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/150"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/176"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/189"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/201"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/214"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/229"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/237"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/242"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/247"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/30/429/422/251"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/255"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/258"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/262"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/263"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/268"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/269"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/272"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/276"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/280"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/282"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/30/429/422/285"), (some "431/154/264/386/254"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
