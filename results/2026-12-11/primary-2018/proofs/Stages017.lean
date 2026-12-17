import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/412/548/0/539/412"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/426"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/440"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/460"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/479"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/1"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/18"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/32"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/47"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/64"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/76"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/89"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/412/548/0/539/102"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/548/0/539/113"), (some "497/139/412/549/230/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/412/549/0"), (some "565/142/108/545/135/494"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/135"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/252"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/364"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/412"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/426"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/440"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/460"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/479"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/1"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/412/549/18"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/32"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/47"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/64"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/76"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/89"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/102"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/113"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/124"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/136"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/153"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/164"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/412/549/175"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/186"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/197"), (some "565/142/108/545/135/500"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/0"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/135"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/252"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/364"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/412"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/426"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/440"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/460"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/479"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/412/548/0/539/1"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/18"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/32"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/47"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/64"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/76"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/89"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/102"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/548/0/539/113"), (some "565/142/108/545/135/503"), (some ⟨2020, 3, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/412/549/0"), (some "565/140/53/498/135"), (some ⟨2019, 10, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/252/549/0"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/549/135"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/252/549/252"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/549/364"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/549/412"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/549/426"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/549/440"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/549/460"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/0"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/135"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/252"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/364"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/412"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/426"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/252/548/0/539/440"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/460"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/479"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/1"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/18"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/32"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/47"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/64"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/76"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/0/539/89"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/135/539/0"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/252/548/135/539/135"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "499/139/252/548/135/539/252"), (some "551/139/75/545/135"), (some ⟨2018, 5, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"551/139/75/545/135", ⟨2018, 5, 28, by decide +kernel⟩, ⟨["499/139/252/549/0", "499/139/252/549/135", "499/139/252/549/252", "499/139/252/549/364", "499/139/252/549/412", "499/139/252/549/426", "499/139/252/549/440", "499/139/252/549/460", "499/139/252/548/0", "499/139/252/548/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "499/139/364/549/0"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/252"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/364"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/412"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/426"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/479"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/1"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/549/18"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/548/135/539/0"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/548/135/539/135"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "499/139/364/548/135/539/252"), (some "551/142/30/545/135"), (some ⟨2020, 5, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
