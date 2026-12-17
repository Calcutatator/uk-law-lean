import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "437/154/285/386/149/421"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/17/430/119/305"), (some "437/154/285/386/149/421"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/119/347"), (some "437/154/285/386/149/421"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/134"), (some "437/154/285/386/149/425"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/134"), (some "437/153/46/386/149/390"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/176/0"), (some "437/154/285/386/149/425"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/0/422/0"), (some "437/154/285/386/149/426"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/0/422/149"), (some "437/154/285/386/149/426"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/149"), (some "437/154/285/386/149/428"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/0"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/149"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/254"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/17/429/254/422/284"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/305"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/318"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/331"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/347"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/363"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/1"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/17"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/30"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/49"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/61"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/75"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/17/429/254/422/87"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/102"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/119"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/134"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/150"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/176"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/189"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/201"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/214"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/254/422/229"), (some "437/154/285/386/149/432"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/0"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/149"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/17/429/284/422/254"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/284"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/305"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/318"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/331"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/347"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/363"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/1"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/17"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/30"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/49"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/284/422/61"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/17/429/284/422/75"), (some "437/153/46/386/149/392"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/0"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/149"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/254"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/284"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/305"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/318"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/331"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/347"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/305/422/363"), (some "437/154/285/386/149/438"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/0"), (some "437/154/285/386/149/442"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/149"), (some "437/154/285/386/149/442"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/17/429/318/422/254"), (some "437/154/285/386/149/442"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/347"), (some "437/154/285/386/149/442"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/363"), (some "437/154/285/386/149/442"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/1"), (some "437/154/285/386/149/442"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/17"), (some "437/154/285/386/149/442"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/284"), (some "437/153/46/386/149/394"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/305"), (some "437/153/46/386/149/394"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/318"), (some "437/153/46/386/149/394"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/318/422/331"), (some "437/153/46/386/149/394"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/331/422/0"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/331/422/149"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/331/422/254"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/17/429/331/422/284"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/331/422/305"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/331/422/318"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/331/422/331"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/429/331/422/347"), (some "437/154/285/386/149/444"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/0"), (some "437/154/285/386/149/383"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/149"), (some "437/154/285/386/149/388"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/254"), (some "437/154/285/386/149/390"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/284"), (some "437/154/285/386/149/392"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/305"), (some "437/154/285/386/149/394"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/318"), (some "437/154/285/386/149/396"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/331"), (some "437/154/285/386/149/398"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/17/430/347"), (some "437/154/285/386/149/400"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/363"), (some "437/154/285/386/149/402"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/0"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/149"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/254"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/284"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/305"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/318"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/331"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/347"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/363"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/1"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
