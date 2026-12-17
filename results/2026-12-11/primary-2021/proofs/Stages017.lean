import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/108/290/134"), (some "280/111/184/255/108/260"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/260", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/154"), (some "280/111/184/255/108/262"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/262", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/174"), (some "280/111/184/255/108/264"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/264", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/174"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/187"), (some "280/111/184/255/108/266"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/266", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/207"), (some "280/111/184/255/108/268"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/268", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/225"), (some "280/111/184/255/108/269"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/269", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/237"), (some "280/111/184/255/108/270"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/270", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/1"), (some "280/111/184/255/108/274"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/274", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/19"), (some "280/111/184/255/108/275"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/275", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/35"), (some "280/111/184/255/108/276"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/276", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/35"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/53"), (some "280/111/184/255/108/277"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/277", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/66"), (some "280/111/184/255/108/278"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/278", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/66"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/108/290/78"), (some "280/111/184/255/108/281"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/281", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/88"), (some "280/111/184/255/108/282"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/282", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/97"), (some "280/111/184/255/108/285"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/285", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/105"), (some "280/111/184/255/108/286"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/286", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/106"), (some "280/111/184/255/108/288"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/288", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/109"), (some "280/111/184/255/108/292"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/292", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/117"), (some "280/111/184/255/108/293"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/293", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/118"), (some "280/111/184/255/108/297"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/297", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/118"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/119"), (some "280/111/184/255/108/299"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/299", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/123"), (some "280/111/184/255/108/301"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/301", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/123"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/125"), (some "280/111/184/255/108/302"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/302", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/125"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/127"), (some "280/111/184/255/108/303"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/303", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/127"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/108/290/128"), (some "280/111/184/255/108/254"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/254", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/135"), (some "280/111/184/255/108/259"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/259", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/139"), (some "280/111/184/255/108/261"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/261", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/142"), (some "280/111/184/255/108/263"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/263", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/142"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/144"), (some "280/111/184/255/108/265"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/265", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/145"), (some "280/111/184/255/108/267"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/267", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/145"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/187/290/0"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/0"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/0"), (some "279/110/187/290/162/0/253/270"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/108"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/108"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/108"), (some "279/110/187/290/162/0/253/270"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/134"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/134"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/134"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/154"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/154"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/154"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/174"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/174"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/174"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/187/0"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/187/134"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/187/0"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/187/134"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/187/108"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/187/108"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/187/108"), (some "279/110/187/290/162/0/253/271"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/207"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/207"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/207"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/225"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/225"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/225"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/237"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/237"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/237"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/1"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/1"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/1"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/19"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/19"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/19"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/35"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/35"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/35"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/53"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/53"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/53"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/66"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/66"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/66"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/78"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/78"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/78"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/88"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/88"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/88"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/97"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/97"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/97"), (some "279/110/187/290/162/0/253/272"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/105"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/105"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/105"), (some "279/110/187/290/162/0/253/272"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/106"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/106"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/106"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/109"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/109"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/109"), (some "279/110/187/290/162/0/253/273"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/117"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/117"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
