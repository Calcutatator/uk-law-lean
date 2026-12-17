import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/364/286/506"), (some "565/143/335/498/460/525/573"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/286/509"), (some "565/143/335/498/460/525/573"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/286/515"), (some "565/143/335/498/460/525/573"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/426/506/559"), (some "565/143/335/498/460/525/574"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/426/512"), (some "565/143/335/498/460/525/574"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/426/515"), (some "565/143/335/498/460/525/574"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/426/525/520"), (some "565/143/335/498/460/525/575"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/426/529/520"), (some "565/143/335/498/460/525/576"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/426/529/522"), (some "565/143/335/498/460/525/576"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/426/552"), (some "565/143/335/498/460/525/577"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/479"), (some "565/143/335/498/460/525/578"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/1"), (some "565/143/335/498/460/525/579"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/18/500"), (some "565/143/335/498/460/525/580"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/32/500"), (some "565/143/335/498/460/525/581"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/76/252"), (some "565/143/335/498/460/525/582"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/76/364"), (some "565/143/335/498/460/525/582"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/47"), (some "565/143/335/498/460/525/583"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/64/0"), (some "565/143/335/498/460/525/584"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/64/364"), (some "565/143/335/498/460/525/585"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/76/0"), (some "565/143/335/498/460/525/586"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/102"), (some "565/143/335/498/460/525/587"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/113"), (some "565/143/335/498/460/525/588"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/0"), (some "565/143/335/498/460/525/589"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/135"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/124/252"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/364"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/494"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/500"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/503"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/506"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/509/520"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/512"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/515"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/518"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/426"), (some "565/143/335/498/460/525/590"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/136"), (some "565/143/335/498/460/525/591"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/186/0"), (some "565/143/335/498/460/525/592"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/153/0"), (some "565/143/335/498/460/525/593"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/153/135/500/520"), (some "565/143/335/498/460/525/594"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/175/0"), (some "565/143/335/498/460/525/595"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "565/143/335/498/460/525/596"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "497/139/135/549/135"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/135"), (some "565/144/478/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/135"), (some "565/144/477/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/135"), (some "565/144/476/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/494", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/135"), (some "565/144/475/498/135/494"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/494", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/135"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/135"), (some "565/144/474/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/494", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/135"), (some "565/144/473/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/135"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/135"), (some "565/143/41/498/252/494"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/135"), (some "565/143/40/498/252/494"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/252"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/252"), (some "565/144/478/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/144/477/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/144/476/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/494", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/144/475/498/135/494"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/494", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/144/474/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/494", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/144/473/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/252"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/143/41/498/252/494"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/252"), (some "565/143/40/498/252/494"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/252"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/364"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/364"), (some "565/144/478/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/144/477/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/144/476/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/494", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/144/475/498/135/494"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/494", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/144/474/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/494", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/135", "497/139/135/549/252", "497/139/135/549/364"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/144/473/498/252/494"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/364"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/143/41/498/252/494"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/143/40/498/252/494"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/364"), (some "565/142/28/545/252/135/494"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/364"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/412"), (some "565/142/28/545/135/494"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/412"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/426"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/426"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/426"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/426"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/426"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/426"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/426"), (some "565/144/474/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/426"), (some "565/144/473/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/426"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/426"), (some "565/143/41/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/426"), (some "565/143/40/498/252/500"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/426"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/440"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/440"), (some "565/144/478/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/144/477/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/144/476/498/252/500"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/500", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/440"), (some "565/144/475/498/135/500"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/500", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/426", "497/139/135/549/440", "497/139/135/549/460", "497/139/135/549/479", "497/139/135/549/1", "497/139/135/549/18", "497/139/135/549/32", "497/139/135/549/47", "497/139/135/549/64"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
