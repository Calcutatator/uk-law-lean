import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/387"), (some "565/144/475/498/135/509"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/509", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/144/475/498/252"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/252", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/144/474/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/144/473/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/143/41/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/143/40/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/398"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/398"), (some "565/144/478/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/144/477/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/398"), (some "565/144/476/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/144/475/498/135/509"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/509", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/144/475/498/252"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/252", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/144/474/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/144/473/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/398"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/143/41/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/398"), (some "565/143/40/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/398"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/404"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/404"), (some "565/144/478/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/404"), (some "565/144/477/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/144/476/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/144/475/498/135/509"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/509", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/144/475/498/252"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/252", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/144/474/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/144/473/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/404"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/143/41/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/404"), (some "565/143/40/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/404"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/405"), (some "565/142/28/545/135/509"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/405"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/406"), (some "565/142/28/545/135/509"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/406"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/408"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/408"), (some "565/144/478/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/144/477/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/144/476/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/512", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/144/475/498/135/512"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/512", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/144/474/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/512", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/144/473/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/408"), (some "565/143/41/498/252/512"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/143/40/498/252/512"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), (some "565/142/28/545/252/135/503"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/410"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/410"), (some "565/144/478/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/144/477/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/144/476/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/512", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/144/475/498/135/512"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/512", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/144/474/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/512", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/144/473/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/410"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/143/41/498/252/512"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/410"), (some "565/143/40/498/252/512"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/410"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/411"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/411"), (some "565/144/478/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/144/477/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/144/476/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/512", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/144/475/498/135/512"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/512", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/144/474/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/512", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/408", "497/139/135/549/410", "497/139/135/549/411"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/144/473/498/252/512"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/411"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/143/41/498/252/512"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/411"), (some "565/143/40/498/252/512"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/411"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/413"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/413/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/413/0"), (some "565/144/478/498/252/515"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), (some "565/144/477/498/252/515"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), (some "565/144/476/498/252/515"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), (some "565/144/475/498/135/515"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), (some "565/144/474/498/252/515"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/413/0"), (some "565/144/473/498/252/515"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), (some "565/143/41/498/252/515"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/0"), (some "565/143/40/498/252/515"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/364"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/413/412"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/413/364"), (some "565/144/478/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/144/478/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/364"), (some "565/144/477/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/144/477/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/364"), (some "565/144/476/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/518", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/413/364", "497/139/135/549/413/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/413/412"), (some "565/144/476/498/252/518"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/518", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/413/364", "497/139/135/549/413/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel
