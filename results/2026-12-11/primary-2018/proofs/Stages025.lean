import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/252/539/406"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/408"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/410"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/411"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/413"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/415"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/416"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/417"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/418"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/419"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/420"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/421"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/252/539/422"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/425"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/427"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/428"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/429"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/252/539/432"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/0"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/135"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/252"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/364"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/412"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/426"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/252/548/364/539/440"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/460"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/479"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/364/539/1"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/252/548/412"), (some "557/139/446/498/135"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "557/140/435/498/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/435/498/135/494", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/364/549/252/412/500", "555/139/364/549/252/412/503", "555/139/364/549/252/426", "555/139/364/549/252/479", "555/139/364/549/252/1"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "555/139/364/549/364/0"), (some "557/140/435/498/135/500"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/549/364/364"), (some "557/140/435/498/135/500"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/549/252/412/494"), (some "557/139/8/498/135"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/8/498/135", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["555/139/364/549/252/412/494"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/364/549/0"), (some "557/139/447/498/252/494"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/447/498/252/494", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["555/139/364/549/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/364/549/135"), (some "557/139/447/498/252/500"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/447/498/252/500", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["555/139/364/549/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨none, (some "557/139/447/498/252/503"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [⟨"557/139/447/498/252/503", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["555/139/364/549/252/0", "555/139/364/549/252/135", "555/139/364/549/252/252", "555/139/364/549/252/364", "555/139/364/549/252/440", "555/139/364/549/252/460", "555/139/364/549/252/18"], []⟩, none, .whole⟩], .targetUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/364/549/364/135"), (some "557/139/447/498/252/506"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/549/364/252"), (some "557/139/447/498/252/506"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/549/364/364"), (some "557/139/447/498/252/506"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/549/412"), (some "557/139/447/498/252/509"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [⟨"557/139/447/498/252/509", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["555/139/364/549/412"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "555/139/364/549/426"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/549/440"), (some "557/139/447/498/252/512"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/447/498/252/512", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["555/139/364/549/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/364/549/460"), (some "557/139/447/498/135/500"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/447/498/135/500", ⟨2018, 7, 1, by decide +kernel⟩, ⟨["555/139/364/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/364/549/479"), (some "557/139/447/498/252/515"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/447/498/252/515", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["555/139/364/549/479"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/364/549/1"), (some "557/139/447/498/135/503"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/447/498/135/503", ⟨2018, 7, 1, by decide +kernel⟩, ⟨["555/139/364/549/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/364/549/18"), (some "557/139/447/498/135/506"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [⟨"557/139/447/498/135/506", ⟨2018, 7, 1, by decide +kernel⟩, ⟨["555/139/364/549/18"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "555/139/364/549/32"), (some "557/139/447/498/135/509"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/139/447/498/135/509", ⟨2018, 7, 1, by decide +kernel⟩, ⟨["555/139/364/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/364/548/539/0"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/364/548/539/135"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/548/539/252"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/548/539/364"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/548/539/412"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/548/539/426"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/364/548/539/440"), (some "557/139/447/498/135/494"), (some ⟨2018, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/426/549/0"), (some "557/140/493/498/135"), (some ⟨2019, 2, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/493/498/135", ⟨2019, 2, 1, by decide +kernel⟩, ⟨["555/139/426/549/0", "555/139/426/549/135", "555/139/426/549/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/426/549/135"), (some "557/140/493/498/135"), (some ⟨2019, 2, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/493/498/135", ⟨2019, 2, 1, by decide +kernel⟩, ⟨["555/139/426/549/0", "555/139/426/549/135", "555/139/426/549/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/426/549/252"), (some "557/140/493/498/135"), (some ⟨2019, 2, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/493/498/135", ⟨2019, 2, 1, by decide +kernel⟩, ⟨["555/139/426/549/0", "555/139/426/549/135", "555/139/426/549/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/364/0"), (some "557/140/437/498/252/494"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/494", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/0", "555/139/440/549/364/135", "555/139/440/549/364/252", "555/139/440/549/364/364", "555/139/440/549/364/412", "555/139/440/549/364/426", "555/139/440/549/364/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/364/135"), (some "557/140/437/498/252/494"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/494", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/0", "555/139/440/549/364/135", "555/139/440/549/364/252", "555/139/440/549/364/364", "555/139/440/549/364/412", "555/139/440/549/364/426", "555/139/440/549/364/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/364/252"), (some "557/140/437/498/252/494"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/494", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/0", "555/139/440/549/364/135", "555/139/440/549/364/252", "555/139/440/549/364/364", "555/139/440/549/364/412", "555/139/440/549/364/426", "555/139/440/549/364/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/440/549/364/364"), (some "557/140/437/498/252/494"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/494", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/0", "555/139/440/549/364/135", "555/139/440/549/364/252", "555/139/440/549/364/364", "555/139/440/549/364/412", "555/139/440/549/364/426", "555/139/440/549/364/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/364/412"), (some "557/140/437/498/252/494"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/494", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/0", "555/139/440/549/364/135", "555/139/440/549/364/252", "555/139/440/549/364/364", "555/139/440/549/364/412", "555/139/440/549/364/426", "555/139/440/549/364/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/364/426"), (some "557/140/437/498/252/494"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/494", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/0", "555/139/440/549/364/135", "555/139/440/549/364/252", "555/139/440/549/364/364", "555/139/440/549/364/412", "555/139/440/549/364/426", "555/139/440/549/364/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/364/440"), (some "557/140/437/498/252/494"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/494", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/0", "555/139/440/549/364/135", "555/139/440/549/364/252", "555/139/440/549/364/364", "555/139/440/549/364/412", "555/139/440/549/364/426", "555/139/440/549/364/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/460/135"), (some "557/140/437/498/252/500"), (some ⟨2019, 5, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/252/500", ⟨2019, 5, 1, by decide +kernel⟩, ⟨["555/139/440/549/460/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/76/0"), none, (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/549/76/135"), none, (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/549/76/252"), (some "557/140/437/498/135/0/533"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/533", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/76/364"), (some "557/140/437/498/135/0/533"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/533", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/76/412"), (some "557/140/437/498/135/0/533"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/533", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/89"), (some "557/140/437/498/135/0/536"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/536", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/89"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/548/539/135"), (some "557/140/437/498/135/0/538"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/440/548/539/252"), (some "557/140/437/498/135/0/538"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/548/539/364"), (some "557/140/437/498/135/0/538"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/548/539/412"), (some "557/140/437/498/135/0/538"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/548/539/426"), (some "557/140/437/498/135/0/538"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/549/0"), (some "557/140/437/498/135/0/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/494", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/252"), (some "557/140/437/498/135/0/500"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/500", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/364/460"), (some "557/140/437/498/135/0/503"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/503", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/364/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/412"), (some "557/140/437/498/135/0/506"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/506", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨none, (some "557/140/437/498/135/0/509"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/509", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/426/0", "555/139/440/549/426/364", "555/139/440/549/426/412", "555/139/440/549/426/426", "555/139/440/549/426/479", "555/139/440/549/426/1", "555/139/440/549/426/18", "555/139/440/549/426/47", "555/139/440/549/426/64", "555/139/440/549/426/76"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "555/139/440/549/440"), (some "557/140/437/498/135/0/512"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/512", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/460/0"), (some "557/140/437/498/135/0/515"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/515", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/460/0", "555/139/440/549/460/252", "555/139/440/549/460/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/460/252"), (some "557/140/437/498/135/0/515"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/515", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/460/0", "555/139/440/549/460/252", "555/139/440/549/460/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/440/549/460/364"), (some "557/140/437/498/135/0/515"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/515", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/460/0", "555/139/440/549/460/252", "555/139/440/549/460/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/479/252"), (some "557/140/437/498/135/0/518"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/518", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/479/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/1/252"), (some "557/140/437/498/135/0/520"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/549/1/364"), (some "557/140/437/498/135/0/520"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/440/549/18/0"), (some "557/140/437/498/135/0/525"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/525", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/18/0", "555/139/440/549/18/135", "555/139/440/549/18/252", "555/139/440/549/18/364", "555/139/440/549/18/412", "555/139/440/549/18/426", "555/139/440/549/18/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/18/135"), (some "557/140/437/498/135/0/525"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/525", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/18/0", "555/139/440/549/18/135", "555/139/440/549/18/252", "555/139/440/549/18/364", "555/139/440/549/18/412", "555/139/440/549/18/426", "555/139/440/549/18/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/18/252"), (some "557/140/437/498/135/0/525"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/525", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/18/0", "555/139/440/549/18/135", "555/139/440/549/18/252", "555/139/440/549/18/364", "555/139/440/549/18/412", "555/139/440/549/18/426", "555/139/440/549/18/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/18/364"), (some "557/140/437/498/135/0/525"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/525", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/18/0", "555/139/440/549/18/135", "555/139/440/549/18/252", "555/139/440/549/18/364", "555/139/440/549/18/412", "555/139/440/549/18/426", "555/139/440/549/18/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/18/412"), (some "557/140/437/498/135/0/525"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/525", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/18/0", "555/139/440/549/18/135", "555/139/440/549/18/252", "555/139/440/549/18/364", "555/139/440/549/18/412", "555/139/440/549/18/426", "555/139/440/549/18/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/18/426"), (some "557/140/437/498/135/0/525"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/525", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/18/0", "555/139/440/549/18/135", "555/139/440/549/18/252", "555/139/440/549/18/364", "555/139/440/549/18/412", "555/139/440/549/18/426", "555/139/440/549/18/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/18/440"), (some "557/140/437/498/135/0/525"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/525", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/18/0", "555/139/440/549/18/135", "555/139/440/549/18/252", "555/139/440/549/18/364", "555/139/440/549/18/412", "555/139/440/549/18/426", "555/139/440/549/18/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "555/139/440/549/32"), (some "557/140/437/498/135/0/527"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"557/140/437/498/135/0/527", ⟨2019, 3, 1, by decide +kernel⟩, ⟨["555/139/440/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 3, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
