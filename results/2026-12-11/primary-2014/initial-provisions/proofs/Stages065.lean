import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/87/422/229"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/237"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/242"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/247"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/251"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/255"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/258"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/262"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/268"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/269"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/272"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/276"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/87/422/280"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/282"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/285"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/288"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/291"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/293"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/294"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/295"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/297"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/301"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/302"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/150"), (some "437/156/19/427/305/388"), (some ⟨2017, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/87/422/263"), (some "437/156/19/427/305/390"), (some ⟨2017, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/102/422/75/0"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/0"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/149"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/254"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/284"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/305"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/318"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/331"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/347"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/363"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/1"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/119/422/17"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/119/422/30"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/0"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/149"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/254"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/284"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/305"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/318"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/331"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/347"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/363"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/134/422/1"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/150/422/318/254"), (some "437/156/252/386/149/383"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/189"), (some "437/156/252/386/149/383"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/0"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/149"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/254"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/284"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/305"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/318/0"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/318/149"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/318/284"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/331"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/347"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/150/422/363"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/1"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/17"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/30"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/49"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/61"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/75"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/87"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/102"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/119"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/134"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/150/422/150"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/150/422/176"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/61"), (some "437/153/260/386/254/383"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/75"), (some "437/153/260/386/254/383"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/87"), (some "437/153/260/386/254/383"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/102"), (some "437/153/260/386/254/383"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/119"), (some "437/153/260/386/254/383"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/134/149"), (some "437/153/260/386/254/388"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/134/254"), (some "437/153/260/386/254/388"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/134/305"), (some "437/153/260/386/254/388"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/134/318"), (some "437/153/260/386/254/388"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/150"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/176"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/430/189"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/201"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/214"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/229"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/237"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/242"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/247"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/251"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/255"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/258"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/262"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/263"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
