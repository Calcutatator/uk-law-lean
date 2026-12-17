import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/413/364"), (some "565/144/475/498/135/518"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/518", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/413/364", "497/139/135/549/413/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/144/475/498/135/518"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/518", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/413/364", "497/139/135/549/413/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/413/364"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/364"), (some "565/144/474/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/518", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/413/364", "497/139/135/549/413/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/144/474/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/518", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/413/364", "497/139/135/549/413/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/413/364"), (some "565/144/473/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/144/473/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/364"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/412"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/364"), (some "565/143/41/498/252/518"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/143/41/498/252/518"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/413/364"), (some "565/143/40/498/252/518"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/143/40/498/252/518"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/415"), (some "565/144/478/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), (some "565/144/477/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), (some "565/144/476/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/520", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/415"), (some "565/144/475/498/135/520"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/520", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/415"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), (some "565/144/474/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/520", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/415"), (some "565/144/473/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), (some "565/143/41/498/252/520"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/415"), (some "565/143/40/498/252/520"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/416"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/416"), (some "565/144/478/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/416"), (some "565/144/477/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/416"), (some "565/144/476/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/520", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/416"), (some "565/144/475/498/135/520"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/520", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/416"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/416"), (some "565/144/474/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/520", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/416"), (some "565/144/473/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/416"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/416"), (some "565/143/41/498/252/520"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/416"), (some "565/143/40/498/252/520"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/416"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/417"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/417"), (some "565/144/478/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/417"), (some "565/144/477/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/417"), (some "565/144/476/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/520", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/417"), (some "565/144/475/498/135/520"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/520", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/417"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/417"), (some "565/144/474/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/520", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/415", "497/139/135/549/416", "497/139/135/549/417"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/417"), (some "565/144/473/498/252/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/417"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/417"), (some "565/143/41/498/252/520"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/417"), (some "565/143/40/498/252/520"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/417"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/418"), (some "565/142/28/545/252/0/509"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/418"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/419"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/419"), (some "565/144/478/498/252/525"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/144/477/498/252/525"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/144/476/498/252/525"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/525", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/419"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/144/475/498/135/525"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/525", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/419"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/144/474/498/252/525"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/525", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/419"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/144/473/498/252/525"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/419"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/143/41/498/252/525"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/419"), (some "565/143/40/498/252/525"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/419"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/420"), (some "565/142/28/545/252/0/512"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/420"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/420/0"), (some "565/142/28/545/364/135/494"), (some ⟨2021, 1, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/420/364"), (some "565/142/28/545/364/135/500"), (some ⟨2021, 1, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/420/412"), (some "565/142/28/545/364/135/500"), (some ⟨2021, 1, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/420/426"), (some "565/142/28/545/364/135/500"), (some ⟨2021, 1, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/421"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/422"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/425"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/425"), (some "565/144/478/498/252/527"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/144/477/498/252/527"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/144/476/498/252/527"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/527", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/425"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/144/475/498/135/527"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/527", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/425"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/144/474/498/252/527"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/527", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/425"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/144/473/498/252/527"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/143/41/498/252/527"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), (some "565/143/40/498/252/527"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/427"), (some "565/142/28/545/252/0/515"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/427"), (some "565/142/28/545/364/135/503"), (some ⟨2021, 1, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/427"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/428"), (some "565/142/28/545/364/0"), (some ⟨2021, 1, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/428"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/429"), (some "565/142/28/545/364/0"), (some ⟨2021, 1, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/429"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/432"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/432"), (some "565/144/478/498/252/529"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/432"), (some "565/144/477/498/252/529"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/432"), (some "565/144/476/498/252/529"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/529", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/432", "497/139/135/549/433", "497/139/135/549/434", "497/139/135/549/435"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/432"), (some "565/144/475/498/135/529"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/529", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/432", "497/139/135/549/433", "497/139/135/549/434", "497/139/135/549/435"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
