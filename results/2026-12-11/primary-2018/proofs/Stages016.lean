import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/364/549/479"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/1"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/18"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/32"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/47"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/64"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/76"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/89"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/102"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/113"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/124"), (some "497/139/364/549/124/0"), (some ⟨2018, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/364/549/124/0", ⟨2018, 6, 14, by decide +kernel⟩, ⟨["497/139/364/549/124", "497/139/364/549/136"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 14, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/136"), (some "497/139/364/549/124/0"), (some ⟨2018, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/364/549/124/0", ⟨2018, 6, 14, by decide +kernel⟩, ⟨["497/139/364/549/124", "497/139/364/549/136"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 14, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/364/548/0"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/0"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/135"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/252"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/364"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/412"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/426"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/440"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/460"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/479"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/1"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/18"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/364/548/135/539/32"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/47"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/64"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/548/135/539/76"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/0"), (some "565/139/455/498/135/494"), (some ⟨2018, 6, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/364/549/135"), (some "565/139/455/498/135/500"), (some ⟨2018, 6, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/364/549/252"), (some "565/139/455/498/252/494"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/494", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/252", "497/139/364/549/364", "497/139/364/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/364"), (some "565/139/455/498/252/494"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/494", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/252", "497/139/364/549/364", "497/139/364/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/412"), (some "565/139/455/498/252/494"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/494", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/252", "497/139/364/549/364", "497/139/364/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/426"), (some "565/139/455/498/252/500"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/500", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/426", "497/139/364/549/440", "497/139/364/549/460", "497/139/364/549/479"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/440"), (some "565/139/455/498/252/500"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/500", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/426", "497/139/364/549/440", "497/139/364/549/460", "497/139/364/549/479"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/460"), (some "565/139/455/498/252/500"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/500", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/426", "497/139/364/549/440", "497/139/364/549/460", "497/139/364/549/479"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/364/549/479"), (some "565/139/455/498/252/500"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/500", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/426", "497/139/364/549/440", "497/139/364/549/460", "497/139/364/549/479"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/1"), (some "565/139/455/498/252/503"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/503", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/18"), (some "565/139/455/498/252/506"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/506", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/18", "497/139/364/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/32"), (some "565/139/455/498/252/506"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/506", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/18", "497/139/364/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/47"), (some "565/139/455/498/252/509"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/509", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/47", "497/139/364/549/64", "497/139/364/549/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/64"), (some "565/139/455/498/252/509"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/509", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/47", "497/139/364/549/64", "497/139/364/549/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/76"), (some "565/139/455/498/252/509"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/455/498/252/509", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/47", "497/139/364/549/64", "497/139/364/549/76"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/364/549/89"), (some "565/139/455/498/252/512"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/512", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/89", "497/139/364/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/102"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/113"), (some "565/139/455/498/135/503"), (some ⟨2018, 6, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/364/548/0"), (some "565/139/455/498/252/512"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/512", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/89", "497/139/364/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/0"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/364/548/135/539/135"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/252"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/364"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/412"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/426"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/440"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/460"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/479"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/1"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/18"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/32"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/47"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/364/548/135/539/64"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/548/135/539/76"), (some "565/139/455/498/252/515"), (some ⟨2018, 8, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"565/139/455/498/252/515", ⟨2018, 8, 15, by decide +kernel⟩, ⟨["497/139/364/549/102", "497/139/364/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "497/139/412/549/0"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/135"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/252"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/364"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/412"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/426"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/440"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/460"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/479"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/1"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/412/549/18"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/32"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/47"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/64"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/76"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/89"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/102"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/113"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/124"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/136"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/153"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/164"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/412/549/175"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/186"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/197"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/208"), (some "497/139/412/549/230/0/494"), (some ⟨2018, 8, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/412/549/230/0/494", ⟨2018, 8, 10, by decide +kernel⟩, ⟨["497/139/412/549/208", "497/139/412/549/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "497/139/412/549/219"), (some "497/139/412/549/230/0/494"), (some ⟨2018, 8, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/412/549/230/0/494", ⟨2018, 8, 10, by decide +kernel⟩, ⟨["497/139/412/549/208", "497/139/412/549/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "497/139/412/549/230"), (some "497/139/412/549/230/0/500"), (some ⟨2018, 8, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/412/549/230/0/500", ⟨2018, 8, 10, by decide +kernel⟩, ⟨["497/139/412/549/230"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "497/139/412/549/241"), (some "497/139/412/549/230/0/503"), (some ⟨2018, 8, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/412/549/230/0/503", ⟨2018, 8, 10, by decide +kernel⟩, ⟨["497/139/412/549/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "497/139/412/549/253"), (some "497/139/412/549/230/0/506"), (some ⟨2018, 8, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/412/549/230/0/506", ⟨2018, 8, 10, by decide +kernel⟩, ⟨["497/139/412/549/253"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "497/139/412/548/0/539/0"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/135"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/252"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/364"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
