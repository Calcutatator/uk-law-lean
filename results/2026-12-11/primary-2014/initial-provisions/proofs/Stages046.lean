import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/30/422/324"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/325"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/326"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/327"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/329"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/330/0"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/330/149"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/332"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/333"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/335"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/336"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/337"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/30/422/338"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/339"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/340"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/343"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/344"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/348"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/349"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/351"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/353"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/354"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/356"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/357"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/30/422/358"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/360/0"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/360/149"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/362"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/364"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/366"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/368"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/370"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/372"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/375"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/377"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/378"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/30/422/379"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/381"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/2"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/6"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/8"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/9"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/10"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/11"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/12"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/14"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/15"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/16"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/30/422/18"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/19"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/20"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/21"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/23"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/24"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/25"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/26"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/36"), (some "437/154/355/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/295"), (some "437/154/355/386/284"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/27"), (some "437/154/355/386/284"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/29"), (some "437/154/355/386/284"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/30/422/31"), (some "437/154/355/386/284"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/32"), (some "437/154/355/386/284"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/34"), (some "437/154/355/386/284"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/276"), (some "437/154/194/386/149"), (some ⟨2015, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/293/0"), (some "437/154/194/386/149"), (some ⟨2015, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/293/284"), (some "437/154/194/386/149"), (some ⟨2015, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/303"), (some "437/154/118/386/149"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/306/0"), (some "437/154/118/386/149"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/306/254"), (some "437/154/118/386/149"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/307"), (some "437/154/118/386/149"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/308"), (some "437/154/118/386/149"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/149/0"), (some "437/153/365/386/149/411/402"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/30/422/149/305"), (some "437/153/365/386/149/411/402"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/258/0"), (some "437/153/365/386/149/411/403"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/258/305"), (some "437/153/365/386/149/411/403"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/294/0"), (some "437/153/365/386/149/411/404"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/294/284"), (some "437/153/365/386/149/411/404"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/297/0"), (some "437/153/365/386/149/411/405"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/297/305"), (some "437/153/365/386/149/411/405"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/330/0"), (some "437/153/365/386/149/411/438"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/330/254"), (some "437/153/365/386/149/411/438"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/330/284"), (some "437/153/365/386/149/411/438"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/360/0"), (some "437/153/365/386/149/411/439"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/30/422/360/254"), (some "437/153/365/386/149/411/439"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/149/429/49/422/318"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/331"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/347"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/363"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/1"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/30"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/49"), (some "437/154/355/386/254/458"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/0"), (some "437/153/265/386/149/398/402"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/149"), (some "437/153/265/386/149/398/402"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/254"), (some "437/153/265/386/149/398/402"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/284"), (some "437/153/265/386/149/398/402"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/149/429/49/422/305"), (some "437/153/265/386/149/398/402"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
