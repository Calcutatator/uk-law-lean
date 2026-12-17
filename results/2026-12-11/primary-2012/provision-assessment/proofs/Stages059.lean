import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/96/422/300"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/302"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/305"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/306"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/308"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/309"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/311"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/314"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/315"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/319"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/320"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/322"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/96/422/324"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/326"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/327"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/328"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/329"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/331"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/332"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/333"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/336"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/338"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/339"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/96/422/341"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/108/422/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/278"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/301"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/321"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/337"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/354"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/367"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/380"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/1"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/13"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/28"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/108/422/44"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/56"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/70"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/83"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/96"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/108"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/123"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/139"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/164"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/177"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/189"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/201"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/108/422/214"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/229"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/241"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/253"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/264"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/279"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/285"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/287"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/290"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/293"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/295"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/297"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/108/422/298"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/299"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/300"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/302"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/305"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/306"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/308"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/309"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/311"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/314"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/315"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/319"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/108/422/320"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/322"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/324"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/326"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/327"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/328"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/329"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/331"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/332"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/333"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/336"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/338"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/108/422/339"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/341"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/342"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/344"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/345"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/347"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/349"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/351"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/353"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/355"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/356"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/108/422/357"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
