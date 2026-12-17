import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/430/2"), (some "437/153/361/386/331/390"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/11"), (some "437/154/279/386/149/392"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/12"), (some "437/153/361/386/331/392"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/26"), (some "437/153/94/386/254/0/383"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/27"), (some "437/153/94/386/254/0/388"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/29"), (some "437/153/94/386/254/0/390"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/31"), (some "437/153/94/386/254/0/392"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/32"), (some "437/153/94/386/254/0/394"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/34"), (some "437/153/94/386/254/0/396"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/36/0"), (some "437/153/94/386/254/0/398"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/36/149"), (some "437/153/94/386/254/0/398"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/38"), (some "437/153/94/386/318/383"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/430/41"), (some "437/153/94/386/318/388"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/42/0"), (some "437/153/94/386/254/0/400"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/42/0"), (some "437/153/94/386/305/0"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/42/0"), (some "437/153/94/386/318/390"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/42/0"), (some "437/153/94/386/347"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/42/149"), (some "437/153/94/386/318/390"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/42/254"), (some "437/153/94/386/318/390"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/42/284"), (some "437/153/94/386/318/390"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/284/383"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/430/43/149/383"), (some "437/153/94/386/254/0/402"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/43/149/388"), (some "437/153/94/386/254/0/402"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/318/392"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/430/45/149/383"), (some "437/153/94/386/254/0/407"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/45/149/388"), (some "437/153/94/386/254/0/407"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/45/149/390"), (some "437/153/94/386/254/0/407"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/48/0"), (some "437/153/94/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/48/0"), (some "437/153/94/386/318/394"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/48/149"), (some "437/153/94/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/48/254"), (some "437/153/94/386/284/388"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/50"), (some "437/153/94/386/284/390"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/51"), (some "437/153/94/386/254/0/409"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/52"), (some "437/153/94/386/254/0/411"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/53"), (some "437/153/94/386/254/0/413"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/54"), (some "437/153/94/386/254/0/415"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/0/422/0"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/149"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/254"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/284"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/305"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/318"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/331"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/347"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/363"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/1"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/0/422/17"), (some "437/153/361/386/305/396"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/0"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/149/422/149"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/254"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/284"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/305"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/318"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/331"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/347"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/363"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/1"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/17"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/30"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/49"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/149/422/61"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/75"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/87"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/102"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/119"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/134"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/150"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/176"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/189"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/201"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/214"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/229"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/149/422/237"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/242"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/247"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/251"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/255"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/258"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/262"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/263"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/268"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/269"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/272"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/276"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/149/422/280"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/282"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/285"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/288"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/291"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/293"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/294"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/295"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/297"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/301"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/302"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/303"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
