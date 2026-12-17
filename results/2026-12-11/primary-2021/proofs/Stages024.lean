import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/19/283/53/187"), (some "280/110/136/255/108/258"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "280/110/136/255/108/258"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "295/110/0/290/30/253"), (some "280/110/129/255/108/134/275"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/30/253"), (some "280/110/129/255/108/174/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/30/258"), (some "280/110/129/255/108/154"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/52/258"), (some "280/110/129/255/108/108"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/52/258"), (some "280/110/129/255/108/108"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/52/258"), (some "280/110/129/255/108/134/276"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/110/129/255/108/134/276", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/52/258"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/134/0"), (some "280/110/129/255/108/134/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/134/134"), (some "280/110/129/255/108/134/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/134/154"), (some "280/110/129/255/108/134/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/154"), (some "280/110/129/255/108/134/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/110/129/255/108/134/258", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/154"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/225/283/174"), (some "280/110/129/255/108/134/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/110/129/255/108/134/260", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/174"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/187"), (some "280/110/129/255/108/134/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/110/129/255/108/134/262", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/187"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/207"), (some "280/110/129/255/108/134/264"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/110/129/255/108/134/264", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/207"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/1/0"), (some "280/110/129/255/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "280/110/129/255/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/35"), (some "280/110/129/255/108/134/268"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/53"), (some "280/110/129/255/108/134/269"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/110/129/255/108/134/269", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/53"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/66"), (some "280/110/129/255/108/134/270"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/110/129/255/108/134/270", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/66"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/0"), (some "280/110/129/255/108/134/275"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/78"), (some "280/110/129/255/108/154/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/88"), (some "280/110/129/255/108/154/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/97"), (some "280/110/129/255/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/225/283/105"), (some "280/110/129/255/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/106"), (some "280/110/129/255/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/109"), (some "280/110/129/255/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/117"), (some "280/110/129/255/108/154/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/118/258"), (some "280/110/129/255/108/154/264"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/119"), (some "280/110/129/255/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/123"), (some "280/110/129/255/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/125"), (some "280/110/129/255/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/127/0"), (some "280/110/129/255/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/127/134"), (some "280/110/129/255/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/108/0"), (some "280/110/129/255/108/174/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/108/108"), (some "280/110/129/255/108/174/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/225/283/108/134"), (some "280/110/129/255/108/174/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/237/0"), (some "280/110/129/255/108/174/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/237/108"), (some "280/110/129/255/108/174/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/237/134"), (some "280/110/129/255/108/174/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/19"), (some "280/110/129/255/108/174/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/0"), (some "280/110/129/255/108/174/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/78/108"), (some "280/110/129/255/108/108"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/78/108"), (some "280/110/129/255/108/108"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/78/134"), (some "280/110/129/255/108/134/274"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/110/129/255/108/134/274", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/289/19/283/78/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 1, by decide +kernel⟩], 1),
  (⟨none, (some "296/110/40/287/108"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "295/110/0/289/134/283/19"), (some "296/110/65/287/108/258"), (some ⟨2021, 12, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/30/253"), (some "280/110/124/255/108/0/253"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/30/258"), (some "280/110/124/255/108/108/253"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/52/258"), (some "280/110/124/255/108/0/258"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/52/258"), (some "280/110/124/255/108/108/258"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/108"), (some "296/110/216/287/108/253"), (some ⟨2021, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/35/0"), (some "296/110/216/287/108/253"), (some ⟨2021, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/35/108"), (some "296/110/216/287/108/258"), (some ⟨2021, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/0"), (some "280/110/124/255/108/0/253"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/108/134"), (some "280/110/124/255/108/0/260"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/225/0"), (some "280/110/124/255/108/0/262"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/237/0"), (some "280/110/124/255/108/0/264"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/19"), (some "280/110/124/255/108/0/266"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/88"), (some "280/110/124/255/108/108/253"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/225/283/118/253"), (some "280/110/124/255/108/108/260"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/127/108"), (some "280/110/124/255/108/108/262"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/53/0"), (some "280/110/124/255/108/0/258"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/53/108"), (some "280/110/124/255/108/0/268"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/53/187"), (some "280/110/124/255/108/0/268"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/35"), (some "280/110/124/255/108/108/264"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/66"), (some "280/110/124/255/108/108/266"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "296/110/247/287/108/174/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "295/110/0/290/8/0"), (some "296/110/247/287/108/134/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/8/134"), (some "296/110/247/287/108/134/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/8/154"), (some "296/110/247/287/108/134/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/11"), (some "296/110/247/287/108/134/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"296/110/247/287/108/134/258", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/11"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/12"), (some "296/110/247/287/108/134/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"296/110/247/287/108/134/260", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/12"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/290/14"), (some "296/110/247/287/108/134/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"296/110/247/287/108/134/262", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/14"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/290/15"), (some "296/110/247/287/108/134/264"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"296/110/247/287/108/134/264", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/15"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/290/20/0"), (some "296/110/247/287/108/174/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/20/134"), (some "296/110/247/287/108/174/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/20/154"), (some "296/110/247/287/108/174/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/0"), (some "296/110/247/287/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/108/253"), (some "296/110/247/287/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/134"), (some "296/110/247/287/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/154"), (some "296/110/247/287/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/174"), (some "296/110/247/287/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/187"), (some "296/110/247/287/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/22/207"), (some "296/110/247/287/108/134/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/24"), (some "296/110/247/287/108/134/268"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/26"), (some "296/110/247/287/108/134/269"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"296/110/247/287/108/134/269", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/26"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/290/27"), (some "296/110/247/287/108/134/270"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"296/110/247/287/108/134/270", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/27"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/290/46/108"), (some "296/110/247/287/108/108"), (some ⟨2021, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/46/134"), (some "296/110/247/287/108/134/274"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"296/110/247/287/108/134/274", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/46/134", "295/110/0/290/46/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/0/290/46/154"), (some "296/110/247/287/108/134/274"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"296/110/247/287/108/134/274", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/0/290/46/134", "295/110/0/290/46/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/0/289/207/283/0"), (some "296/110/247/287/108/154/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/108"), (some "296/110/247/287/108/154/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/134"), (some "296/110/247/287/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/154"), (some "296/110/247/287/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/174"), (some "296/110/247/287/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
