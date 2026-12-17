import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/303"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/306"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/307"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/308"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/309"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/321"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/322"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/325"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/326"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/327"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/329"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/330"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/332"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/333"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/335"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/337/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/337/149"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/338"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/339"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/340"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/343"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/344"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/348"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/349"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/351"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/353"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/354"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/357"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/381"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/6"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/8"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/9"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/11/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/11/149/383"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/15/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/16"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/18"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/20/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/20/254"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/21"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/23"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/24/388"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/25"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/26"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/31/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/32"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/34"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/38"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/41"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/42"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/43"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/51"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/53"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/54"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/55"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/65"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/66"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/254/347/388"), (some "437/155/300/386/254/398/402"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/149"), (some "437/155/300/386/254/398/403"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/155/300/386/254/398/403"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/254/347/388"), (some "437/154/140/386/149/398/402"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/149"), (some "437/154/140/386/149/398/403"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/154/140/386/149/398/403"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/176/429/331/422/70"), (some "437/154/140/386/149/398/404"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/65"), (some "437/154/140/386/149/398/405"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/17"), (some "437/154/140/386/254/396/402"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/30/149"), (some "437/154/140/386/254/396/403"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/30/0"), (some "437/154/140/386/254/396/404"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/49"), (some "437/154/140/386/254/396/405"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/154/140/386/254/396/438"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/176/429/331/422/75/0"), (some "437/154/140/386/254/396/439"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/87"), (some "437/154/140/386/254/396/440"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/102"), (some "437/154/140/386/254/396/440"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/119"), (some "437/154/140/386/254/396/440"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/149"), (some "437/154/140/386/254/396/441"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/254/347/388"), (some "437/154/69/386/149/396/402"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/149"), (some "437/154/69/386/149/396/403"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/154/69/386/149/396/403"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/176/429/331/422/254/347/388"), (some "437/154/69/386/254/396/402"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/149"), (some "437/154/69/386/254/396/403"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/154/69/386/254/396/403"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/176/429/331/422/254/347/388"), (some "437/154/69/386/284/390/402"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/149"), (some "437/154/69/386/284/390/403"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/154/69/386/284/390/403"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/176/429/331/422/149"), (some "437/153/266/386/149/149/394/402"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/378"), (some "437/153/266/386/149/149/394/403"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/31/0"), (some "437/153/266/386/149/149/394/404"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/31/149/388"), (some "437/153/266/386/149/149/394/405"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/331/422/31/254"), (some "437/153/266/386/149/149/394/438"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/363/422/0"), (some "437/153/125/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/363/422/149"), (some "437/153/125/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/363/422/254"), (some "437/153/125/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/363/422/284"), (some "437/153/125/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/363/422/305"), (some "437/153/125/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/363/422/318"), (some "437/153/125/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/176/429/363/422/331"), (some "437/153/125/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
