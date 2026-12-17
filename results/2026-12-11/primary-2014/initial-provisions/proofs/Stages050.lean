import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/149/422/306"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/307"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/308"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/309"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/311"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/312"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/314"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/315"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/316"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/317"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/319"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/320"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/149/422/321"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/322"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/324"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/325"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/326"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/327"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/329"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/330"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/149/422/332"), (some "437/153/361/386/284/396"), (some ⟨2014, 4, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/312"), (some "437/154/279/386/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/314"), (some "437/154/279/386/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/315"), (some "437/154/279/386/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/254/422/316"), (some "437/154/279/386/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/0"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/149"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/254"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/284"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/305"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/318"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/331"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/347"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/363"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/1"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/17"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/254/422/30"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/49"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/61"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/75"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/87"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/102"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/119"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/134"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/150"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/176"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/189"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/201"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/254/422/214"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/229"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/237"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/242"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/247"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/251"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/255"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/258"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/262"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/263"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/268"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/269"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/254/422/272"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/276"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/280"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/282"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/285"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/288"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/291"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/293"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/294"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/295"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/297"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/301"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/254/422/302"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/303"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/306"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/307"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/308"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/309"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/311"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/317"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/319"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/320"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/321"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/322"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/254/422/324"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/325"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/326"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/327"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/329"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/330"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/332"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/333"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/335"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/336"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/337"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/254/422/338"), (some "437/153/361/386/331/383"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
