import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/145"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/145"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/147"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/147"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/148"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/148"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/150"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/150"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/152"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/152"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/155"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/155"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/158"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/158"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/160"), (some "296/111/170/287/108/269"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/269", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/160", "295/110/135/290/161"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/160"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/161"), (some "296/111/170/287/108/269"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/269", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/160", "295/110/135/290/161"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/161"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/162"), (some "296/110/47/287/108/264"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/264", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/162"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/162"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/165"), (some "296/110/47/287/108/266"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/266", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/165"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/167"), (some "296/110/47/287/108/268"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/268", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/167"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/167"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/168"), (some "296/110/47/287/108/269"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/269", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/168"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/168"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/170"), (some "280/111/179/255/108/108"), (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/108", ⟨2022, 7, 25, by decide +kernel⟩, ⟨["295/110/135/290/170", "295/110/135/289/108"], ["295/110/135/289/108/283/225", "295/110/135/289/108/284/108"]⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 7, 25, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/170"), (some "295/110/135/290/75/187"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/171"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/171"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/175"), (some "291/111/138/287/108/253"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/253", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/175"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/175"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/175"), (some "280/111/179/255/108/0/258"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/258", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/175", "295/110/135/289/154"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/175"), (some "296/111/170/287/108/270"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"296/111/170/287/108/270", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/175"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/175"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/176"), (some "280/111/179/255/108/0/260"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/260", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/176", "295/110/135/289/174"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/176"), (some "295/110/135/290/75/108/253"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/108/253", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/176", "295/110/135/289/174"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/177"), (some "280/111/179/255/108/0/262"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/262", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/177", "295/110/135/289/187"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/177"), (some "295/110/135/290/75/108/258"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/108/258", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/177", "295/110/135/289/187"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/178"), (some "280/111/179/255/108/0/264"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/264", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/178", "295/110/135/289/207"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/178"), (some "295/110/135/290/75/108/260"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/135/290/75/108/260", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/178", "295/110/135/289/207"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/179"), (some "280/111/179/255/108/0/266"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/266", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/179", "295/110/135/289/225"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/179"), (some "295/110/135/290/75/108/262"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/108/262", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/179", "295/110/135/289/225"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/181"), (some "280/111/179/255/108/0/268"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/268", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/181", "295/110/135/289/237"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/181"), (some "295/110/135/290/75/108/264"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/108/264", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/181", "295/110/135/289/237"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/183"), (some "280/111/179/255/108/0/269"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/269", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/183"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/183"), (some "295/110/135/290/75/108/266"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/108/266", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/183"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/184"), (some "296/113/197/287/108/253"), (some ⟨2024, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"296/113/197/287/108/253", ⟨2024, 5, 17, by decide +kernel⟩, ⟨["295/110/135/290/184"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/184"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/185"), (some "295/110/135/290/75/108/268"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/135/290/75/108/268", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/185"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/186"), (some "280/111/179/255/108/0/270"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/270", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/186"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/186"), (some "295/110/135/290/75/187"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/188"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/188"), (some "296/111/170/287/108/274"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/111/170/287/108/274", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/188"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/188"), none, none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/190"), (some "280/111/179/255/108/0/274"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/274", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/190"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/190"), (some "295/110/135/290/75/187"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/192"), (some "296/111/170/287/108/275"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/275", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/192"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/192"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/196"), (some "295/110/135/290/75/0/253"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/135/290/75/0/253", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/196"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 9, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/198"), (some "291/111/138/287/108/258"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/258", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/198"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/198"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/198"), (some "296/111/170/287/108/276"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"296/111/170/287/108/276", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/198"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/198"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/199"), (some "280/111/179/255/108/0/275"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/275", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/199"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/199"), (some "295/110/135/290/75/187"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/201"), (some "295/110/135/290/75/108/269"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"295/110/135/290/75/108/269", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/201", "295/110/135/289/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/202"), (some "280/111/179/255/108/0/276"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/276", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/202"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/202"), (some "295/110/135/290/75/187"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/205"), (some "296/112/151/287/108/253"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/112/151/287/108/253", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["295/110/135/290/205"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/205"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/206"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/206/0"), (some "296/112/151/287/108/258"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/206/108"), (some "296/112/151/287/108/258"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/206/154"), (some "296/112/151/287/108/258"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/208"), (some "295/110/135/290/75/108/270"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/135/290/75/108/270", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/208"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/209"), (some "280/111/179/255/108/0/277"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/277", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/209"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/209"), (some "295/110/135/290/75/187"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/210"), (some "296/111/170/287/154/253"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/253", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/290/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/210"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/211"), (some "296/111/170/287/154/258"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/111/170/287/154/258", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/290/211"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/211"), (some "295/110/135/290/75"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/213"), (some "296/113/197/287/108/258"), (some ⟨2024, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/113/197/287/108/258", ⟨2024, 5, 17, by decide +kernel⟩, ⟨["295/110/135/290/213", "295/110/135/290/215", "295/110/135/290/217", "295/110/135/290/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/213"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/215"), (some "296/113/197/287/108/258"), (some ⟨2024, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/113/197/287/108/258", ⟨2024, 5, 17, by decide +kernel⟩, ⟨["295/110/135/290/213", "295/110/135/290/215", "295/110/135/290/217", "295/110/135/290/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/215"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/217"), (some "296/113/197/287/108/258"), (some ⟨2024, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/113/197/287/108/258", ⟨2024, 5, 17, by decide +kernel⟩, ⟨["295/110/135/290/213", "295/110/135/290/215", "295/110/135/290/217", "295/110/135/290/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/217"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/218"), (some "296/113/197/287/108/258"), (some ⟨2024, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/113/197/287/108/258", ⟨2024, 5, 17, by decide +kernel⟩, ⟨["295/110/135/290/213", "295/110/135/290/215", "295/110/135/290/217", "295/110/135/290/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/218"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/220"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/222"), (some "296/113/197/287/134"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"296/113/197/287/134", ⟨2024, 9, 1, by decide +kernel⟩, ⟨["295/110/135/290/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/222"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/226"), (some "295/110/135/290/75/108/274"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/135/290/75/108/274", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/226", "295/110/135/290/230"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/227"), (some "296/113/197/287/108/260"), (some ⟨2024, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"296/113/197/287/108/260", ⟨2024, 5, 17, by decide +kernel⟩, ⟨["295/110/135/290/227"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/227"), (some "296/113/197/287/154"), (some ⟨2025, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
