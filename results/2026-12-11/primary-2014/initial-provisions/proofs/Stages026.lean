import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/282/0"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/282/0"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/282/149"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/285"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/288"), (some "431/154/18/386/149/149"), (some ⟨2015, 9, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/291"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/293"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/294"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/295/0"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/295/149"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/295/149"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/297"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/297"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/301"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/301"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/302"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/302"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/303"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/306"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/307"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/308"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/309"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/311"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/312"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/314"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/315"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/316"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/317"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/319"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/320"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/321"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/322"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/324"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/325"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/326"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/327"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/329"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/330"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/332"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/333"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/335"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/336"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/337"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/337"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/338"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/339"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/340"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/343"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/344"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/348"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/349"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/351"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/353"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/354"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/356"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/357"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/358"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/360"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/362"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/364"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/366"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/368"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/368"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/370"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/372"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/372"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/375"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/377"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/378"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/379"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/381"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/2"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/6"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/8"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/9"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/10"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/11"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/12"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/14"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/15"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/16"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/18"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/19"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/19"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/87/430/20"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/21"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/23"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/23"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/24"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/25"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/26"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/27"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/29"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/31"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/32"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/87/430/34"), (some "431/154/18/386/149/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
