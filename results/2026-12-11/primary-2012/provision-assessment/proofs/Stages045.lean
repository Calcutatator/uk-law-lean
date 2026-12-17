import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/266/396/138/417", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/83"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/142/266/396/138/420", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/96"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/266/396/138/421", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/108"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/266/396/138/424", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/123"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/266/396/138/425", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/139"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/142/266/396/138/426", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/164"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/142/266/396/138/430", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/177"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/83/422/108"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/123"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/139"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/164"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/177"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/0"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/138"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/278"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/301"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/321"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/337"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/354"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/96/422/367"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/380"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/96/422/1"), (some "435/142/266/396/138/420"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/108"), (some "435/142/266/396/138/421"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/0"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/138"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/278"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/301"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/321"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/337"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/354"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/367"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/123/422/380"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/1"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/13"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/28"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/44"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/56"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/70"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/83"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/96"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/108"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/123"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/139"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/123/422/164"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/177"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/189"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/123/422/201"), (some "435/142/266/396/138/424"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/0"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/138"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/278"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/301"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/321"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/337"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/354"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/367"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/139/422/380"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/1"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/13"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/28"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/139/422/44"), (some "435/142/266/396/138/425"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/0"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/138"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/278"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/301"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/321"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/337"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/354"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/164/422/367"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/380"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/1"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/13"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/28"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/44"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/56"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/70"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/83"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/96"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/108"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/123"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/164/422/139"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/164"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/177"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/189"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/201"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/214"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/229"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/241"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/253"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/264"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/279"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/285"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/164/422/287"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/290"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/293"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/295"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/297"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/164/422/298"), (some "435/142/266/396/138/426"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/0"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/138"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/278"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/301"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/321"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/337"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
