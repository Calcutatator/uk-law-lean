import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/363/0"), (some "437/154/355/386/254/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/363/149"), (some "437/154/355/386/254/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/363/254"), (some "437/154/355/386/254/400"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/363/254"), (some "437/153/365/386/149/402"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/1"), (some "437/154/355/386/254/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/1"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/17"), (some "437/154/355/386/254/407"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/30"), (some "437/154/355/386/254/407"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/49"), (some "437/154/355/386/254/407"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/61"), (some "437/154/355/386/254/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/61"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/75"), (some "437/154/355/386/254/411"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/87"), (some "437/154/355/386/254/413"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/87"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/102"), (some "437/153/265/386/149/392"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/102"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/119"), (some "437/153/265/386/149/394"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/119/0"), (some "437/153/365/386/149/407"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/119/149"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/134"), (some "437/154/355/386/254/415"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/134"), (some "437/153/265/386/149/396"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/134"), (some "437/153/373/386/149/388"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/150"), (some "437/154/355/386/254/419"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/176"), (some "437/154/355/386/254/419"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/189"), (some "437/154/355/386/254/419"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/201"), (some "437/154/355/386/254/419"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/214"), (some "437/154/355/386/254/421"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/214"), (some "437/153/365/386/149/409"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/229"), (some "437/154/355/386/254/425"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/237"), (some "437/154/355/386/254/425"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/242"), (some "437/154/355/386/254/425"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/247"), (some "437/154/355/386/254/425"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/251"), (some "437/154/355/386/254/426"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/255"), (some "437/154/355/386/254/428"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/258"), (some "437/154/355/386/254/428"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/262"), (some "437/154/355/386/254/432"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/262"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/263"), (some "437/154/355/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/268"), (some "437/153/365/386/149/390"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/269"), (some "437/153/365/386/149/392"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/272"), (some "437/154/355/386/254/438"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/272"), (some "437/153/365/386/149/394"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/276"), (some "437/154/355/386/254/442"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/280"), (some "437/153/86/386/149/388"), (some ⟨2014, 6, 18, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/280"), (some "437/153/365/386/149/396"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/291"), (some "437/153/365/386/149/398"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/295"), (some "437/155/328/386/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/295"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/295"), (some "437/154/355/386/284"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/295"), (some "437/154/194/386/149"), (some ⟨2015, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/295"), (some "437/154/118/386/149"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/295"), (some "437/153/365/386/149/411"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/301"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/301"), (some "437/153/265/386/149/398"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/0/422/0"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/0/422/149"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/0/422/254"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/0/422/284"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/0/422/305"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/0/422/318"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/0/423/149"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/0"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/149"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/254"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/284"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/305"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/318"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/331"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/347"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/363"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/1"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/17"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/149/422/30"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/49"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/61"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/75"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/87"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/102"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/119"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/134"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/150"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/176"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/189"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/201"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/149/422/214"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/229"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/237"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/242"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/247"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/251"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/0"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/149"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/254"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/284"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/305"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/149/422/318"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
