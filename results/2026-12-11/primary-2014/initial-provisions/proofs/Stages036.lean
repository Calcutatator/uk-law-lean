import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/149/422/149"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/149/422/254"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/149/422/284"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/149/422/305"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/149/422/318"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/149/422/331"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/0"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/149"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/254"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/284"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/305"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/318"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/254/422/331"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/347"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/363"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/1"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/17"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/30"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/49"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/61"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/254/422/75"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/254"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/284"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/305"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/284/422/318"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/331"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/347"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/363"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/1"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/17"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/30"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/49"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/102"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/134"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/150"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/176"), (some "417/154/254/386/284/0/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/284/422/0"), (some "417/153/36/386/284/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/149"), (some "417/153/36/386/284/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/61"), (some "417/153/36/386/284/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/75"), (some "417/153/36/386/284/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/87"), (some "417/153/36/386/284/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/284/422/119"), (some "417/153/36/386/284/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/305/422/0"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/305/422/149"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/305/422/254"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/305/422/284"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/305/422/305"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/305/422/318"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/305/422/331"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/318/422/0"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/318/422/149"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/318/422/254"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/318/422/284"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/318/422/305"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/318/422/318"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/318/422/331"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/331/422/0"), (some "417/153/36/386/149/0/409"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/331/422/149"), (some "417/153/36/386/149/0/409"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/331/422/254"), (some "417/153/36/386/149/0/409"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/331/422/284"), (some "417/153/36/386/149/0/409"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/331/422/305"), (some "417/153/36/386/149/0/409"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/0"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/149"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/254"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/284"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/305"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/318"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/331"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/347"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/363"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/1"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/17"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/347/422/30"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/49"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/61"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/75"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/87"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/102"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/119"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/134"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/150"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/176"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/189"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/201"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/429/347/422/214"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/347/422/229"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/254"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/284"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/305"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/318"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/331"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/347"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/363"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/284/430/1"), none, (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
