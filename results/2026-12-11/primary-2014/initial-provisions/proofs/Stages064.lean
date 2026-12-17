import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/49/422/308"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/309"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/311"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/312"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/314"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/315"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/316"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/317"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/319"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/320"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/321"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/322"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/134/429/49/422/325"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/326"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/327"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/329"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/330"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/332"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/333"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/335"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/336"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/337"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/338"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/49/422/339"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/340"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/343"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/344"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/348"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/349"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/351"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/49/422/353"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/0"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/149"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/254"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/284"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/61/422/305"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/318"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/331"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/347"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/363"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/1"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/17"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/30"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/49"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/61"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/61/422/75"), (some "437/154/54/386/149/149"), (some ⟨2015, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/75"), (some "437/154/98/386/149/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/75/422/87"), (some "437/154/98/386/149/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/102"), (some "437/154/98/386/149/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/119"), (some "437/154/98/386/149/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/134"), (some "437/154/98/386/149/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/176"), (some "437/154/98/386/149/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/189"), (some "437/154/98/386/149/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/0"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/149"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/254"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/284"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/305"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/318"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/75/422/331"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/347"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/363"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/1"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/30"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/49"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/61"), (some "437/154/71/386/254/388"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/17"), (some "437/153/244/386/149"), (some ⟨2014, 10, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/150"), (some "437/153/244/386/149"), (some ⟨2014, 10, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/254"), none, (some ⟨2014, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/331"), none, (some ⟨2014, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/75/422/102"), none, (some ⟨2014, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/87/422/0"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/149"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/254"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/284"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/305"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/318"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/331"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/347"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/363"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/1"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/17"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/30"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/134/429/87/422/49"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/61"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/75"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/87"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/102"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/119"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/134"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/150"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/176"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/189"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/201"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/134/429/87/422/214"), (some "437/156/252/386/254/149"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
