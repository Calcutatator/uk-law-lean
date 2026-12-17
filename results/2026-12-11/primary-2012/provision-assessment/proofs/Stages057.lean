import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/13/422/367"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/380"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/1"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/13"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/28"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/44"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/56"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/70"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/83"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/96"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/108"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/123"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/13/422/139"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/164"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/177"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/189"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/201"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/214"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/229"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/241"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/253"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/264"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/279"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/0"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/13/422/138"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/278"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/301"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/321"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/337"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/354"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/367"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/380"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/1"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/13"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/28"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/44"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/13/422/56"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/70"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/83"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/96"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/108"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/123"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/139"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/164"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/177"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/189"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/201"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/214"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/13/422/229"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/241"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/253"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/264"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/13/422/279"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/278"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/301"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/321"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/337"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/354"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/28/422/367"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/380"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/1"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/13"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/28"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/44"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/56"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/70"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/83"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/96"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/108"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/123"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/28/422/139"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/164"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/177"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/189"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/201"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/214"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/367"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/321"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/337"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/28/422/380"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/44/422/278"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/301"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/321"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/337"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/354"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/367"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/138"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/44/422/354"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/56/422/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/56/422/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/56/422/278"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/56/422/301"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
