import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/49/422/17"), (some "437/153/265/386/149/398/403"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/291"), (some "437/154/334/386/284/383"), (some ⟨2016, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/293"), (some "437/154/334/386/284/388"), (some ⟨2016, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/0"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/284"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/305"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/318"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/331"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/347"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/363"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/1"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/17"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/284/430/30"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/49"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/61"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/75"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/87"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/102"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/119"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/134"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/150"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/189"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/201"), (some "437/154/376/386/149"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/285"), (some "437/154/334/386/254/0/383"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/284/430/288"), (some "437/154/334/386/254/0/388"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/37/386/149/0/383"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/284/430/149/305"), (some "437/153/37/386/149/0/383"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/254"), (some "437/153/37/386/149/0/388"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/176"), (some "437/153/37/386/149/0/390"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/214/0"), (some "437/153/37/386/149/0/392"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/214/254"), (some "437/153/37/386/149/0/392"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/214/305"), (some "437/153/37/386/149/0/392"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/214/318"), (some "437/153/37/386/149/0/392"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/214/149"), (some "437/153/37/386/149/0/392"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/214/284"), (some "437/153/37/386/149/0/392"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/229"), (some "437/153/37/386/149/0/394"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/284/430/237/17"), (some "437/153/37/386/149/0/396"), (some ⟨2014, 5, 23, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/237/30"), (some "437/153/37/386/149/0/396"), (some ⟨2014, 5, 23, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/258"), (some "437/153/37/386/149/0/398"), (some ⟨2014, 5, 23, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/262"), (some "437/153/37/386/149/0/400"), (some ⟨2014, 5, 23, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/272"), (some "437/153/37/386/149/149/383"), (some ⟨2014, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/276"), (some "437/153/37/386/149/149/388"), (some ⟨2014, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/430/280"), (some "437/153/37/386/149/0/402"), (some ⟨2014, 5, 23, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/0"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/149"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/254"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/284"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/305"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/284/429/0/422/318"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/331"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/347"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/363"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/1"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/0/422/17"), (some "437/153/37/386/149/0/407"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/0"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/149"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/254"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/284"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/305"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/318"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/284/429/149/422/331"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/347"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/363"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/1"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/17"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/30"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/284/429/149/422/49"), (some "437/153/37/386/149/0/409"), (some ⟨2014, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/343"), (some "437/153/361/386/305/390"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/284"), (some "437/153/361/386/305/383"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/318"), (some "437/153/361/386/318/390"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/331"), (some "437/153/361/386/305/388"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/347"), (some "437/153/361/386/318/392"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/430/363"), (some "437/153/361/386/284/383"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/1"), (some "437/153/346/386/149"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/17"), (some "437/153/245/386/254"), (some ⟨2014, 10, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/30"), (some "437/153/361/386/284/388"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/49"), (some "437/153/346/386/149"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/61"), (some "437/153/361/386/284/390"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/75/0"), (some "437/153/361/386/284/392"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/75/254"), (some "437/153/361/386/284/392"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/87"), (some "437/153/361/386/284/394"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/102"), (some "437/153/346/386/149"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/134"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/150"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/430/176"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/189"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/201"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/214"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/229"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/237"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/242"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/247"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/251"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/255"), (some "437/153/361/386/254/383"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/255"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/258"), (some "437/153/361/386/254/383"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
