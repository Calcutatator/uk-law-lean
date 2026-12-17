import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/430/268"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/269"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/272"), (some "437/153/260/386/254/390"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/280"), (some "437/153/260/386/254/392"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/282"), (some "437/153/260/386/254/392"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/293"), (some "437/153/260/386/254/394"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/1/149"), (some "437/153/260/386/254/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/1/254"), (some "437/153/260/386/254/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/1/284"), (some "437/153/260/386/254/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/1/305"), (some "437/153/260/386/254/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/1/318"), (some "437/153/260/386/254/396"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 2)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/429/305/422/0/0/390"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/149/0"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/149/149"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/149/254"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/149/284"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/254"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/284"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/305"), (some "437/153/260/386/254/398"), (some ⟨2014, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/49"), (some "437/153/113/386/254/383"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/61"), (some "437/153/113/386/284/383"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/75"), (some "437/153/113/386/284/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/87"), (some "437/153/113/386/284/390"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/430/102"), (some "437/153/113/386/284/392"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/119"), (some "437/153/113/386/284/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/134/0"), (some "437/153/113/386/254/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/134/284"), (some "437/153/113/386/254/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/150"), (some "437/153/113/386/284/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/176"), (some "437/153/113/386/284/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/201"), (some "437/153/113/386/284/400"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/214"), (some "437/153/113/386/284/402"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/229"), (some "437/153/113/386/284/407"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/242"), (some "437/153/113/386/284/409"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/247"), (some "437/153/113/386/284/411"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/251"), (some "437/153/113/386/284/413"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/430/255"), (some "437/153/113/386/284/415"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/258"), (some "437/153/113/386/284/419"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/262"), (some "437/153/113/386/284/421"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/263"), (some "437/153/113/386/284/425"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/269"), (some "437/153/113/386/284/426"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/276"), (some "437/153/113/386/254/390"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/280"), (some "437/153/113/386/284/428"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/285"), (some "437/153/113/386/254/392"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/288"), (some "437/153/113/386/254/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/291"), (some "437/153/113/386/254/396"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/293"), (some "437/153/113/386/284/432"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/294"), (some "437/153/210/386/284/383"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/430/295"), (some "437/153/210/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/297"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/301"), (some "437/153/210/386/284/390"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/430/302"), (some "437/153/210/386/284/392"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/134/388"), (some "437/154/345/386/254"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/150/388"), (some "437/154/345/386/254"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/176/388"), (some "437/154/345/386/254"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/0"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/149"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/254"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/284"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/305"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/429/284/422/318"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/331"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/347"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/363"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/1/0"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/1/331"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/17"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/30"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/49"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/61"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/75"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/87"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/429/284/422/102"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/119"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/134/383"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/150/383"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/284/422/176/383"), (some "437/153/113/386/254/398"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/305/422/0/0/390"), (some "437/153/113/386/284/433"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/318/422/0"), (some "437/153/210/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/318/422/149"), (some "437/153/210/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/318/422/254"), (some "437/153/210/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/318/422/284"), (some "437/153/210/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/318/422/305"), (some "437/153/210/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/0"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/150/429/331/422/149"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/254"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/284"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/305"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/318"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/331"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/347"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/363"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/1"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/17"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/150/429/331/422/30"), (some "437/153/210/386/254"), (some ⟨2014, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/430/1/0"), (some "443/156/47/386/254/390"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
