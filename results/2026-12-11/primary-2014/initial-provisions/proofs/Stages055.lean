import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/17"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/30"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/49"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/61"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/75"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/87"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/102"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/119"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/134"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/150"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/176"), (some "437/154/278/386/284/383"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/189"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/201"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/214"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/229"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/237"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/242"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/247"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/251"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/255"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/258"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/262"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/263"), (some "437/153/236/386/254/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/268"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/269"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/272"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/276"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/280"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/282"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/285"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/288"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/291"), (some "437/153/236/386/254/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/293"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/294"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/295"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/297"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/301"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/302"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/303"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/306"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/307"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/308"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/309"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/311"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/312"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/314"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/315"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/316"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/317"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/319"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/320"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/321"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/322"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/324"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/325"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/326"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/327"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/329"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/330"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/332"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/333"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/335"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/336"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/337"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/338"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/339"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/340"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/343"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/344"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/348"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/349"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/351"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/353"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/354"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/356"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/357"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/358"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/360"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/362"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/364"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/366"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/368"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/370"), (some "437/153/236/386/254/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/372"), (some "443/153/249/386/149/383"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/30/430/372"), (some "437/153/236/386/149/383"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/375"), (some "443/153/249/386/149/388"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/375"), (some "437/153/236/386/149/388"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/377"), (some "443/153/249/386/149/390"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/377"), (some "437/153/236/386/149/390"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/377"), (some "437/153/222/386/149"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/378"), (some "443/153/249/386/149/392"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/378"), (some "437/153/236/386/149/392"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/379"), (some "443/153/39/386/149/383"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/379"), (some "437/153/374/386/149/383"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/381"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/30/430/2/0"), (some "443/153/39/386/149/388"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
