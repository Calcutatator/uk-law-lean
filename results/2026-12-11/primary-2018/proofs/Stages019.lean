import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/460/549/433"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/434"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/435"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/437"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/438"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/439"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/441"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/442"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/445"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/448"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/449"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/451"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/460/549/457"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/461"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/549/463"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/548/0/539/0"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/548/0/539/135"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/460/548/135"), (some "551/140/408/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/0"), (some "551/139/250/545/135/0/494"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/135"), (some "551/139/250/545/135/0/494"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/252"), (some "551/139/250/545/135/0/500"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/364"), (some "551/139/250/545/135/0/500"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/412"), (some "551/139/250/545/135/0/500"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/426"), (some "551/139/250/545/135/0/500"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/440"), (some "551/139/250/545/135/0/500"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/460"), (some "551/139/250/545/135/0/500"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/479"), (some "551/139/250/545/135/0/500"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/1"), (some "551/142/451/545/135/0/494"), (some ⟨2020, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/18"), (some "551/142/451/545/135/0/500"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/32"), (some "551/143/409/545/135/494"), (some ⟨2022, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/143/409/545/135/494", ⟨2022, 1, 17, by decide +kernel⟩, ⟨["499/139/479/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 17, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/47"), (some "551/143/409/545/135/500"), (some ⟨2022, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/143/409/545/135/500", ⟨2022, 1, 17, by decide +kernel⟩, ⟨["499/139/479/549/47"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 17, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/64"), (some "551/143/409/545/135/503"), (some ⟨2022, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/143/409/545/135/503", ⟨2022, 1, 17, by decide +kernel⟩, ⟨["499/139/479/549/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 17, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/76"), (some "551/139/250/545/135/0/503"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/89"), (some "551/139/250/545/135/0/503"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/102"), (some "551/139/250/545/135/0/503"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/113"), (some "551/139/250/545/135/0/503"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/124"), (some "551/139/250/545/135/0/503"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/136"), (some "551/139/250/545/135/0/506"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/153"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/164"), (some "551/139/357/545/135"), (some ⟨2019, 1, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/175"), (some "551/139/250/545/135/0/509"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/186"), (some "551/139/250/545/135/0/512"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/197"), (some "551/139/250/545/135/0/512"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/208"), (some "551/139/250/545/135/0/512"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/219"), (some "551/139/250/545/135/0/512"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/230"), (some "551/140/218/545/252"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/252", ⟨2019, 10, 14, by decide +kernel⟩, ⟨["499/139/479/549/230", "499/139/479/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 14, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/253"), (some "551/142/44/545/135/135/494"), (some ⟨2020, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/264"), (some "551/142/247/545/135/494"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/494", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/549/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/275"), (some "551/139/316/545/135"), (some ⟨2018, 12, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/316/545/135", ⟨2018, 12, 10, by decide +kernel⟩, ⟨["499/139/479/549/275", "499/139/479/548/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 12, 10, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/297"), (some "551/140/218/545/135/494"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/494", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/549/297"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/319"), (some "551/142/247/545/135/500"), (some ⟨2020, 10, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/247/545/135/500", ⟨2020, 10, 8, by decide +kernel⟩, ⟨["499/139/479/549/319"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/331"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/342"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/353"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/365"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/376"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/387"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/398"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/404"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/405"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/406"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/408"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/410"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/411"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/413"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/415"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/416"), (some "551/139/250/545/135/0/515"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/417"), (some "551/139/250/545/135/0/518"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/418"), (some "551/139/250/545/135/0/518"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/419"), (some "551/143/409/545/135/506"), (some ⟨2022, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/143/409/545/135/506", ⟨2022, 1, 17, by decide +kernel⟩, ⟨["499/139/479/549/419"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 17, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/420"), (some "551/139/250/545/135/0/520"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/421"), (some "551/139/250/545/135/0/520"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/422"), (some "551/139/250/545/135/0/520"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/425"), (some "551/139/250/545/135/0/520"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/427"), (some "551/143/409/545/135/509"), (some ⟨2022, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/143/409/545/135/509", ⟨2022, 1, 17, by decide +kernel⟩, ⟨["499/139/479/549/427"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 17, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/428"), (some "551/139/250/545/135/0/525"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/429"), (some "551/139/250/545/135/0/525"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/432"), (some "551/139/250/545/135/0/527"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/433"), (some "551/139/250/545/135/0/527"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/434"), (some "551/139/250/545/135/0/527"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/435"), (some "551/139/250/545/135/0/527"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/437"), (some "551/139/250/545/135/0/527"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/438"), (some "551/139/250/545/135/0/527"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/439"), (some "551/139/250/545/135/0/527"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/479/549/441"), (some "551/140/218/545/135/500"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/140/218/545/135/500", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["499/139/479/549/441"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/442"), (some "551/139/250/545/135/0/529"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/445"), (some "551/139/250/545/135/0/529"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/448"), (some "551/139/250/545/135/0/529"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/449"), (some "551/139/250/545/135/0/529"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/451"), (some "551/139/250/545/135/0/531"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/452"), (some "551/139/250/545/135/135"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/452"), (some "551/139/198/545/135/135"), (some ⟨2018, 9, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/479/549/454"), (some "551/140/218/545/364"), (some ⟨2019, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/140/218/545/364", ⟨2019, 10, 30, by decide +kernel⟩, ⟨["499/139/479/549/454", "499/139/479/549/456"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/456"), (some "551/140/218/545/364"), (some ⟨2019, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"551/140/218/545/364", ⟨2019, 10, 30, by decide +kernel⟩, ⟨["499/139/479/549/454", "499/139/479/549/456"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "499/139/479/549/457"), (some "551/142/44/545/135/0/494"), (some ⟨2020, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/44/545/135/0/494", ⟨2020, 5, 1, by decide +kernel⟩, ⟨["499/139/479/549/457"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "499/139/479/549/461"), (some "551/142/44/545/135/0/500"), (some ⟨2020, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/142/44/545/135/0/500", ⟨2020, 5, 1, by decide +kernel⟩, ⟨["499/139/479/549/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
