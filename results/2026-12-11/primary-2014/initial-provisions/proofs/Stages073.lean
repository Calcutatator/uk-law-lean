import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/429/284/422/331"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/347"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/363"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/1"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/17"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/30"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/49"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/61"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/75"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/87"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/102"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/119"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/429/284/422/134"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/150"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/176"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/189"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/201"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/214"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/229"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/237"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/242"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/247"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/284/422/251"), (some "437/154/277/386/149/0/396"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/363/422/326"), (some "437/154/277/386/149/0/411"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/429/363/422/134"), (some "437/154/277/386/254/388"), (some ⟨2015, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/201/318"), (some "437/163/33/386/149/383"), (some ⟨2023, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/229/305"), (some "437/163/33/386/149/388"), (some ⟨2023, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/336/318"), (some "437/161/341/427/149/383"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/363/422/102"), (some "437/161/341/427/149/388"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/363/422/119"), (some "437/161/341/427/149/390"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/149"), (some "437/153/124/386/254/383"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/254"), (some "437/153/124/386/254/388"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/284"), (some "437/153/124/386/254/390"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/305"), (some "437/153/124/386/254/392"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/318"), (some "437/153/124/386/254/394"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/331/0"), (some "437/153/124/386/254/396"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/430/331/149"), (some "437/153/124/386/254/396"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/331/305"), (some "437/153/124/386/254/396"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/347"), (some "437/153/124/386/254/398"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/363"), (some "437/153/124/386/254/400"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/1"), (some "437/153/124/386/254/402"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/17"), (some "437/153/124/386/254/407"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/30"), (some "437/153/124/386/254/409"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/49"), (some "437/153/124/386/254/411"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/61"), (some "437/153/124/386/254/413"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/102/0"), (some "437/153/124/386/254/415"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/102/254"), (some "437/153/124/386/254/415"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/134"), (some "437/153/124/386/254/419"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/430/150"), (some "437/155/17/386/149/383"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/176"), (some "437/155/17/386/149/388"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/189"), (some "437/155/17/386/149/390"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/201"), (some "437/155/17/386/149/392"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/214"), (some "437/155/17/386/149/394"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/229"), (some "437/155/17/386/149/396"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/237"), (some "437/155/17/386/149/398"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/242"), (some "437/155/17/386/149/400"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/247"), (some "437/155/17/386/149/402"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/251"), (some "437/155/17/386/149/407"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/255"), (some "437/155/17/386/149/409"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/258"), (some "437/155/17/386/149/411"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/430/282"), (some "437/154/359/386/149/383"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/285"), (some "437/153/142/386/149"), (some ⟨2014, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/288"), (some "437/153/124/386/149/383"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/291"), (some "437/153/124/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/293"), (some "437/153/124/386/149/390"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/294"), (some "437/153/124/386/254/421"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/295"), (some "437/153/124/386/254/425"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/297"), (some "437/153/124/386/149/392"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/301"), (some "437/153/124/386/149/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/322"), (some "437/153/124/386/254/426"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/324"), (some "437/153/124/386/254/428"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/326"), (some "437/153/124/386/254/432"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/430/327"), (some "437/153/124/386/254/433"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/332"), (some "437/153/124/386/254/438"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/333"), (some "437/153/124/386/254/442"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/336/318"), (some "437/154/359/386/149/388"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/336/318"), (some "437/153/124/386/149/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/430/336/318"), (some "437/153/124/386/254/444"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/0/422/0"), (some "437/153/124/386/254/458"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/0/422/149"), (some "437/153/124/386/254/458"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/0/422/254"), (some "437/153/124/386/254/458"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/0/422/284"), (some "437/153/124/386/254/458"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/0/422/305"), (some "437/153/124/386/254/458"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/149/422/0"), (some "437/153/124/386/254/459"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/189/429/149/422/149"), (some "437/153/124/386/254/459"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/149/422/254"), (some "437/153/124/386/254/459"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/149/422/284"), (some "437/153/124/386/254/459"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/149/422/305"), (some "437/153/124/386/254/459"), (some ⟨2014, 7, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/0"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/149"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/254"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/284"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/305"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/318"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/331"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/189/429/254/422/347"), (some "437/155/17/386/149/413"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
