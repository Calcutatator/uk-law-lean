import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/430/119/284"), (some "437/155/164/386/149/390"), (some ⟨2016, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/134"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/134/0"), none, (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/134/254"), none, (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/150"), (some "437/155/164/386/149/392"), (some ⟨2016, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/150"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/176"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/189"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/189/0"), none, (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/201"), (some "437/154/169/386/149/383"), (some ⟨2016, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/201"), (some "437/154/71/386/149/149/383"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/201"), none, (some ⟨2014, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/430/201"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/0"), (some "437/154/71/386/149/0/383"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/149"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/254"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/284"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/305"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/318"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/331"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/347"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/214/363"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/229"), (some "437/154/98/386/149/383"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/430/229"), (some "437/154/71/386/254/383"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/229"), none, (some ⟨2014, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/247/0"), (some "437/154/71/386/284"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/247/149"), (some "437/154/71/386/284"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/247/254"), (some "437/154/71/386/149/149/388"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/255"), (some "437/156/252/386/254/0/383"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/255"), (some "437/156/252/386/254/0/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/0"), (some "437/156/252/386/254/0/383"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/149"), (some "437/156/252/386/254/0/383"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/254"), (some "437/156/252/386/254/0/383"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/284"), (some "437/156/252/386/254/0/383"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/0"), (some "437/156/252/386/254/0/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/430/258/149"), (some "437/156/252/386/254/0/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/254"), (some "437/156/252/386/254/0/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/284"), (some "437/156/252/386/254/0/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/305"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/258/305"), (some "437/156/19/427/305/383"), (some ⟨2017, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/262"), (some "437/156/252/386/254/0/383"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/262"), (some "437/156/252/386/254/0/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/263"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/272"), (some "437/154/54/386/149/254"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/276"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/280"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/282"), (some "437/153/211/386/149/0/388"), (some ⟨2014, 9, 12, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/430/285"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/291"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/293"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/294"), (some "437/156/367/427/149/0"), (some ⟨2017, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/295"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/297"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/303"), none, (some ⟨2014, 9, 11, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/306"), (some "437/156/252/386/149/383"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/306"), (some "437/156/252/386/149/388"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/430/308"), (some "437/153/145/386/149"), (some ⟨2014, 7, 23, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/0/422/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/0/422/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/0/422/254"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/0/422/284"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/0/422/305"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/0/422/318"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/0/422/331"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/149/422/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/149/422/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/149/422/254"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/149/422/284"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/254"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/254/422/284"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/305"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/318"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/331"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/347"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/254/422/363"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/284/422/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/284/422/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/284/422/254"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/284/422/284"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/284/422/305"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/305/422/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/305/422/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/305/422/254"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/305/422/284"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/305/422/305"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/318/422/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/318/422/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/318/422/254"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/318/422/284"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/318/422/305"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/318/422/318"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/331/422/0"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/331/422/149"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
