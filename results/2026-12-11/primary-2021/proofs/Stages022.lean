import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/248"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/249"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/250"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/252"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/2"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/4"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/5"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/30/253"), (some "280/111/107/255/134/262"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/30/258"), (some "280/111/107/255/108/253"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/30/258"), (some "280/111/107/255/134/264"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/107/255/134/264", ⟨2022, 8, 1, by decide +kernel⟩, ⟨["295/110/0/290/30/258", "295/110/0/289/225/284/108", "295/110/0/289/225/283/78", "295/110/0/289/225/283/88", "295/110/0/289/225/283/97", "295/110/0/289/225/283/105", "295/110/0/289/225/283/106", "295/110/0/289/225/283/109", "295/110/0/289/225/283/117", "295/110/0/289/225/283/118", "295/110/0/289/225/283/119", "295/110/0/289/225/283/123", "295/110/0/289/225/283/125", "295/110/0/289/225/283/127", "295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/290/52/258"), (some "280/111/107/255/134/268"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/107/255/134/268", ⟨2022, 8, 1, by decide +kernel⟩, ⟨["295/110/0/290/52/258"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/154/283/0"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/154/283/108"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/154/283/134"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/154/283/154"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/154/283/174"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/154/283/187"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/154/283/207"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/174/283/0"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/174/283/108"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/174/283/134"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/174/283/154"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/174/283/174"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/0"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/187/283/108"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/134"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/154"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/174"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/187"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/207"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/225"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/237"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/1"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/19"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/35"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/53"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/187/283/78"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/88"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/97"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/105"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/106"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/117"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/187/283/118"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/88"), (some "280/111/107/255/108/253"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/128"), (some "280/111/107/255/108/258"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/107/255/108/258", ⟨2022, 7, 28, by decide +kernel⟩, ⟨["295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/0/289/225/283/130"), (some "280/111/107/255/108/258"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/107/255/108/258", ⟨2022, 7, 28, by decide +kernel⟩, ⟨["295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/0/289/225/283/131"), (some "280/111/107/255/108/258"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/107/255/108/258", ⟨2022, 7, 28, by decide +kernel⟩, ⟨["295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/0/289/225/283/135"), (some "280/111/107/255/108/258"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/107/255/108/258", ⟨2022, 7, 28, by decide +kernel⟩, ⟨["295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 28, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/225/283/139"), (some "280/111/107/255/108/258"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/107/255/108/258", ⟨2022, 7, 28, by decide +kernel⟩, ⟨["295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/0/289/225/283/1/0"), (some "280/111/107/255/134/258"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/107/255/134/258", ⟨2022, 8, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/1"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "280/111/107/255/134/258"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/107/255/134/258", ⟨2022, 8, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/1"], []⟩, none, .qualified⟩], .targetUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/35"), (some "280/111/107/255/134/260"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/107/255/134/260", ⟨2022, 8, 1, by decide +kernel⟩, ⟨["295/110/0/289/225/283/35"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/0"), (some "280/111/107/255/134/262"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/225/283/88"), (some "280/111/107/255/134/264"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/107/255/134/264", ⟨2022, 8, 1, by decide +kernel⟩, ⟨["295/110/0/290/30/258", "295/110/0/289/225/284/108", "295/110/0/289/225/283/78", "295/110/0/289/225/283/88", "295/110/0/289/225/283/97", "295/110/0/289/225/283/105", "295/110/0/289/225/283/106", "295/110/0/289/225/283/109", "295/110/0/289/225/283/117", "295/110/0/289/225/283/118", "295/110/0/289/225/283/119", "295/110/0/289/225/283/123", "295/110/0/289/225/283/125", "295/110/0/289/225/283/127", "295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/225/283/117"), (some "280/111/107/255/134/264"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/107/255/134/264", ⟨2022, 8, 1, by decide +kernel⟩, ⟨["295/110/0/290/30/258", "295/110/0/289/225/284/108", "295/110/0/289/225/283/78", "295/110/0/289/225/283/88", "295/110/0/289/225/283/97", "295/110/0/289/225/283/105", "295/110/0/289/225/283/106", "295/110/0/289/225/283/109", "295/110/0/289/225/283/117", "295/110/0/289/225/283/118", "295/110/0/289/225/283/119", "295/110/0/289/225/283/123", "295/110/0/289/225/283/125", "295/110/0/289/225/283/127", "295/110/0/289/225/283/128", "295/110/0/289/225/283/130", "295/110/0/289/225/283/131", "295/110/0/289/225/283/135", "295/110/0/289/225/283/139"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/19/283/88"), (some "280/111/107/255/134/266"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/6/154"), (some "296/110/247/287/108/174/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/20/108"), (some "296/110/247/287/108/174/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/23"), (some "296/110/247/287/108/174/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/207/0"), (some "296/110/247/287/108/154/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/207/283/207/134"), (some "296/110/247/287/108/154/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/207/108"), (some "296/110/247/287/108/154/262"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/225/258"), (some "296/110/247/287/108/154/264"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/237"), (some "296/110/247/287/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/1"), (some "296/110/247/287/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/19"), (some "296/110/247/287/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/35/0"), (some "296/110/247/287/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/35/134"), (some "296/110/247/287/108/154/266"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/0"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/108"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/134"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/154"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/174"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/187"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/207"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/225"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/237"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/1"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/19"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/35"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/53"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/66"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/78"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/88"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/97"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/105"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/106"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/109"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/117"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/118"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/119"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/123"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/125"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/127"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/128"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/130"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
