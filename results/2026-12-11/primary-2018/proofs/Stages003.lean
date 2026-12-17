import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/440"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/142/28/545/252/135/500"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/460"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/460"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/460"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), (some "565/142/28/545/252/135/500"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/460"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/479"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/479"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/479"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/479"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/479"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/479"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/479"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/479"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/479"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/479"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/479"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/479"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/1"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/1"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/1"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/1"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/1"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/1"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/1"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/1"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/1"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/1"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/1"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/1"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/18"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/18"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/18"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/18"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/18"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/18"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/18"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/18"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/18"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/18"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/18"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/18"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/32"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/32"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/32"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/32"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/32"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/32"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/32"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/32"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/32"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/32"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/32"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/32"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/47"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/47"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/47"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/47"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/47"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/47"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/47"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/47"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/47"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/47"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/47"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/47"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/64"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/64"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/64"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/64"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/64"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/64"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/64"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/64"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/64"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/64"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/64"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/64"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/76"), (some "565/142/28/545/135/500"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/76"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/89"), (some "565/142/28/545/252/0/494"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
