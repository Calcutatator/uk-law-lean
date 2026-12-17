import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/549/1"), (some "557/144/485/545/252/520"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/18"), (some "557/144/485/545/364/494"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/144/485/545/364/494", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["556/139/253/549/18"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "556/139/253/549/331/0"), (some "557/144/485/545/252/525"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/440"), (some "557/144/485/545/252/525"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/460"), (some "557/144/485/545/252/525"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/0"), (some "557/144/485/545/252/525"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/440"), (some "557/144/485/545/252/525"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/460"), (some "557/144/485/545/252/525"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/342"), (some "557/144/485/545/252/527"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/342"), (some "557/144/485/545/252/527"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/353"), (some "557/144/485/545/252/529"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/353"), (some "557/144/485/545/252/529"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/549/365"), (some "557/144/485/545/364/500"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/144/485/545/364/500", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["556/139/253/549/365"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "556/139/253/549/376"), (some "557/144/485/545/364/503"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/144/485/545/364/503", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["556/139/253/549/376"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "556/139/253/549/387"), (some "557/144/485/545/252/531"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/387"), (some "557/144/485/545/252/531"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/398"), (some "557/144/485/545/252/533"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/398"), (some "557/144/485/545/252/533"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/404"), (some "557/144/485/545/252/536"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/404"), (some "557/144/485/545/252/536"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/135"), (some "557/145/436/545/135"), (some ⟨2024, 5, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/252"), (some "557/145/436/545/135"), (some ⟨2024, 5, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/364"), (some "557/145/436/545/135"), (some ⟨2024, 5, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/331/412"), (some "557/145/436/545/135"), (some ⟨2024, 5, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/549/331/426"), (some "557/145/436/545/135"), (some ⟨2024, 5, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/264/549/0"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/549/135"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/549/252"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/549/364"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/549/412"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/549/426"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/0"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/135"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/252"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/364"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/412"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/264/548/0/539/426"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/440"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/460"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/479"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/1"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/18"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/32"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/47"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/64"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/76"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/89"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/102"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/264/548/0/539/113"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/124"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/0/539/136"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/135/539/0"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/135/539/135"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/135/539/252"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/135/539/364"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/264/548/135/539/412"), (some "557/140/423/545/135"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/423/545/135", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["556/139/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "556/139/286/549/252"), (some "557/142/186/545/252/494"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"557/142/186/545/252/494", ⟨2020, 4, 6, by decide +kernel⟩, ⟨["556/139/286/549/252"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "556/139/286/548/539/0"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/135"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/252"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/286/548/539/364"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/412"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/426"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/440"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/460"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/479"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/1"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/18"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/32"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/47"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/64"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/76"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/286/548/539/89"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/102"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/113"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/124"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/136"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/153"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/164"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/175"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/186"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/197"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/208"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/219"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/286/548/539/230"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/241"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/253"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/264"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/275"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/286"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/297"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/308"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/319"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/331"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/342"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/353"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
