import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/429/149/422/255"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/258"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/262"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/263"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/268"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/269"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/272"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/276"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/280"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/282"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/285"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/288"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/429/149/422/291"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/293"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/0"), none, (some ⟨2015, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/331"), none, (some ⟨2015, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/1/149"), none, (some ⟨2015, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/87"), none, (some ⟨2015, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/102"), none, (some ⟨2015, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/201"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/149/254"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/363"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/189"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/149/422/262"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/429/254/422/0"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/149"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/254"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/284"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/305"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/318"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/331"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/347"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/363"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/1"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/17"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/30"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/429/254/422/49"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/61"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/75"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/87"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/102"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/254"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/254/422/75"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/0"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨(some "387/153/87/429/284/422/17"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/149"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/254"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/429/284/422/284"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/305"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/318"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/331"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/347"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "387/153/87/429/284/422/1/75"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/1/134"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/429/284/422/30"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 2),
  (⟨(some "387/153/87/429/305"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/102/430/0"), (some "431/154/347/386/149"), (some ⟨2015, 3, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/102/430/149"), (some "431/154/347/386/149"), (some ⟨2015, 3, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/102/430/254"), (some "431/154/347/386/149"), (some ⟨2015, 3, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/102/430/284"), (some "431/154/347/386/149"), (some ⟨2015, 3, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/102/430/305"), (some "431/154/347/386/149"), (some ⟨2015, 3, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/335"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/336"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/340"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/343"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/348"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/349"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/351"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/354"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/119/430/356"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/357"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/375"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/377"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/378"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/2"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/6"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/8"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/52"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/429/305/422/318/0"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/429/305/422/318/149"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/429/305/422/201"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/119/429/305/422/242"), none, (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/87/30"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/87/49"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/38"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/42"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/45"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/48"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/430/52"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/429/305/422/269"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/429/305/422/282"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/429/305/422/285"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/119/429/305/422/288"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
