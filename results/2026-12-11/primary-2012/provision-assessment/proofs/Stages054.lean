import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/143/307/396/138", ⟨2013, 2, 27, by decide +kernel⟩, ⟨["434/142/164/427/301"], []⟩, none, .qualified⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/301/422/56"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/70"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/83"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/96"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/108"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/123"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/139"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/164"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/177"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/189"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/214"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/229"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/301/422/241"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/253"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/264"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/279"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/285"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/287"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/290"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/293"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/295"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/297"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/298"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/299"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/301/422/300"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/302"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/305"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/306"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/308"), (some "435/143/307/396/138"), (some ⟨2013, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/427/301/422/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/278"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/301"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/321"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/337"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/354"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/301/422/367"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/380"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/1"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/13"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/28"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/44"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/56"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/70"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/83"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/96"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/108"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/123"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/301/422/139"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/164"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/177"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/189"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/201"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/214"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/229"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/241"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/253"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/264"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/279"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/285"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/301/422/287"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/290"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/293"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/295"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/297"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/298"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/299"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/300"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/302"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/305"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/306"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/308"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/301/422/354"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/201"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/96"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/301/422/229/301"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/278"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/301"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/321"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/337"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/354"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/367"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/427/321/422/380"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/1"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/13"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/28"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/44"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/56"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/70"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/83"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/96"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/108"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/56"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/427/321/422/301"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
