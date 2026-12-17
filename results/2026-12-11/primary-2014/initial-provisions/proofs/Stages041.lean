import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "435/153/0/429/149/422/61"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/75"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/87"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/102"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/119"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "435/153/0/429/149/422/150"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/0"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/149/430/0/0"), (some "434/153/284/386/149"), (some ⟨2014, 11, 14, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/149/430/0/149"), (some "434/153/305/386/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/149/430/0/254"), (some "434/153/305/386/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/149/430/149"), (some "434/153/305/386/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "435/153/149/430/254"), (some "434/153/305/386/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/149/430/284"), (some "434/153/284/386/149"), (some ⟨2014, 11, 14, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/149/429"), (some "434/153/305/386/149"), (some ⟨2014, 11, 17, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/0"), (some "437/153/296/386/254/383"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/149"), (some "437/153/296/386/254/383"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/254"), (some "437/153/296/386/254/383"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/284"), (some "437/153/296/386/254/383"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/305"), (some "437/153/296/386/254/383"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/318"), (some "437/153/296/386/254/383"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/331"), (some "437/153/296/386/149"), (some ⟨2014, 3, 4, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/347"), (some "437/153/296/386/254/388"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/363"), (some "437/153/296/386/254/388"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/0/430/1"), (some "437/153/296/386/254/388"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/17"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/30"), (some "437/153/296/386/254/392"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/49"), (some "437/153/296/386/284"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/61"), (some "437/153/296/386/254/394"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/102"), (some "437/153/296/386/254/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/430/119"), (some "437/153/296/386/254/396"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/0"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/149"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/254"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/284"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/305"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/0/429/0/422/318"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/331"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/347"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/363"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/1"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/17"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/30"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/49"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/61"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/75"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/87"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/102"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/0/429/0/422/119"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/134"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/150"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/0/422/176"), (some "437/153/296/386/254/390"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/149/422/0"), (some "437/153/296/386/254/392"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/149/422/149"), (some "437/153/296/386/254/392"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/149/422/254"), (some "437/153/296/386/254/392"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/149/422/284"), (some "437/153/296/386/254/392"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/149/422/305"), (some "437/153/296/386/254/392"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/0/429/149/422/318"), (some "437/153/296/386/254/392"), (some ⟨2014, 3, 31, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/0"), (some "437/154/355/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149"), (some "437/154/355/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/149/0"), (some "437/153/265/386/149/383"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/149"), (some "437/153/265/386/149/383"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/0"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/149"), (some "437/153/373/386/149/383"), (some ⟨2014, 4, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/0"), (some "437/153/365/386/149/383"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/149"), (some "437/153/365/386/149/383"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/254"), (some "437/153/265/386/149/388"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/284"), (some "437/153/265/386/149/388"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/305"), (some "437/153/265/386/149/388"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/149/318"), (some "437/153/265/386/149/388"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/154/355/386/254/390"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/149/430/254/305"), (some "437/154/355/386/254/390"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/254/318"), (some "437/154/355/386/254/390"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/254/331"), (some "437/154/355/386/254/390"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/254/305"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/254/318"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/254/331"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/154/355/386/254/392"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/149/430/284/0/388"), (some "437/154/355/386/254/392"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/284/0/388"), (some "437/153/265/386/149/390"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/305"), (some "437/153/265/386/149/392"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/305"), (some "437/153/86/386/149/383"), (some ⟨2014, 6, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/305"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/318"), (some "437/154/355/386/254/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/430/318"), (some "437/153/86/386/149/383"), (some ⟨2014, 6, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/318"), (some "437/153/365/386/149/388"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/0"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/149"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/254"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/284"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/305"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/318"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/331"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/347"), (some "437/154/355/386/254/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/331/347"), (some "437/153/365/386/149/400"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/430/347"), (some "437/154/355/386/254/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
