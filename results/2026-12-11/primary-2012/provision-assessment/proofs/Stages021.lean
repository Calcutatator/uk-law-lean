import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/142/221/396/138/138/404", ⟨2012, 10, 22, by decide +kernel⟩, ⟨["434/142/321/427/354/422/0"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/283/396/138/138/398", ⟨2013, 8, 1, by decide +kernel⟩, ⟨["434/142/321/427/367/422/301"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/278/422/177"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/189"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/201"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/214"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/229"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/177"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/189"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/201"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/214"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/229"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/177"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/189"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/278/422/201"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/214"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/229"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/177"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/189"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/201"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/214"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/229"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/177"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/189"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/201"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/214"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/278/422/229"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/177"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/189"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/201"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/214"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/229"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/301"), (some "435/143/296/396/367/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/321"), (some "435/143/296/396/367/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/70"), (some "435/143/296/396/367/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/83"), (some "435/143/296/396/367/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/96"), (some "435/143/296/396/367/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/108"), (some "435/143/296/396/367/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/321/422/0"), (some "435/143/390/396/278/0/400"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/321/422/138"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/321/422/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/149/19/396/138"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .targetUnresolved, [], 3),
  (⟨(some "434/142/321/427/337/422/138"), (some "435/149/19/396/138"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/149/19/396/138"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "434/142/321/427/337/422/354"), (some "435/149/19/396/138"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/337/422/301/0/393"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/337/422/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/0"), (some "435/142/221/396/138/138/404"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/321/427/354/422/138"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/278"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/354/422/321"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/337"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/354"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/367"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/380"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/1/0"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/1/278"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/28"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/83/0"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/354/422/83/138/400"), (some "435/142/221/396/138/138/405"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/367/422/0"), (some "435/142/283/396/138/0/400"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/367/422/138"), (some "435/142/283/396/138/0/400"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/367/422/278"), (some "435/142/283/396/138/0/400"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/367/422/301"), (some "435/142/283/396/138/138/398"), (some ⟨2013, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/427/380/422/0"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/138"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/278"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/321"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/337"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/354"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/367"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/1"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/13"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/28"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/44"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/56"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/70"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/83"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/96"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/108"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/123"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/139"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/164"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/177"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/189"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/201"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/214"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/241"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/253"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/264"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/279"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/285"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/287"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/290"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/293"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/295"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/297"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/298"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
