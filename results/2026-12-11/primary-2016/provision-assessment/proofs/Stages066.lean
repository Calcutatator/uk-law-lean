import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/113/449/353"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/113/449/372"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/113/449/396"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/455/113/449/1"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/455/113/449/21"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/455/126/449/0"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/126/449/150"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/126/449/256"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/126/449/293"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/126/449/312"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/126/449/332"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/126/449/353"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/126/449/372"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/126/449/396"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/138/449/0"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/150"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/256"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/293"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/312"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/332"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/353"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/372"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/396"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/1"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/138/449/21"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/42"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/62"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/80"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/91"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/102"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/113"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/138/449/126"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/151/150"), (some "462/154/3/453/150"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/151/256"), (some "462/154/3/453/150"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/151/293"), (some "462/154/3/453/150"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/151/312"), (some "462/154/3/453/150"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/207/456/25/0"), (some "462/155/277/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/155/277/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/207/456/25/0", "461/154/207/456/25/150", "461/154/207/456/25/256", "461/154/207/456/25/293"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/207/456/25/150"), (some "462/155/277/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/155/277/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/207/456/25/0", "461/154/207/456/25/150", "461/154/207/456/25/256", "461/154/207/456/25/293"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/207/456/25/256"), (some "462/155/277/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/155/277/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/207/456/25/0", "461/154/207/456/25/150", "461/154/207/456/25/256", "461/154/207/456/25/293"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/207/456/25/293"), (some "462/155/277/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/155/277/453/150", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/207/456/25/0", "461/154/207/456/25/150", "461/154/207/456/25/256", "461/154/207/456/25/293"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/207/456/105/0"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/107"), (some "462/155/235/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/109"), (some "462/155/416/425/150"), (some ⟨2017, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/117/0"), (some "462/154/5/453/256"), (some ⟨2016, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/125/0"), (some "462/154/36/453/150/0"), (some ⟨2016, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/125/0"), (some "462/154/36/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/125/150"), (some "462/154/36/453/150/0"), (some ⟨2016, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/125/256"), (some "462/154/36/453/150/0"), (some ⟨2016, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/207/456/125/293"), (some "462/154/36/453/150/0"), (some ⟨2016, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/456/131"), (some "462/154/27/453/150"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/27/453/150", ⟨2016, 11, 28, by decide +kernel⟩, ⟨["461/154/207/456/131", "461/154/207/456/132", "461/154/207/456/133", "461/154/207/456/135", "461/154/207/456/136", "461/154/207/455/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/207/456/132"), (some "462/154/27/453/150"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/27/453/150", ⟨2016, 11, 28, by decide +kernel⟩, ⟨["461/154/207/456/131", "461/154/207/456/132", "461/154/207/456/133", "461/154/207/456/135", "461/154/207/456/136", "461/154/207/455/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/207/456/133"), (some "462/154/27/453/150"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/27/453/150", ⟨2016, 11, 28, by decide +kernel⟩, ⟨["461/154/207/456/131", "461/154/207/456/132", "461/154/207/456/133", "461/154/207/456/135", "461/154/207/456/136", "461/154/207/455/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/207/456/135"), (some "462/154/27/453/150"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/27/453/150", ⟨2016, 11, 28, by decide +kernel⟩, ⟨["461/154/207/456/131", "461/154/207/456/132", "461/154/207/456/133", "461/154/207/456/135", "461/154/207/456/136", "461/154/207/455/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/207/456/136"), (some "462/154/27/453/150"), (some ⟨2016, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/27/453/150", ⟨2016, 11, 28, by decide +kernel⟩, ⟨["461/154/207/456/131", "461/154/207/456/132", "461/154/207/456/133", "461/154/207/456/135", "461/154/207/456/136", "461/154/207/455/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/207/455/151/449/0"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/150"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/256"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/293"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/312"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/332"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/207/455/151/449/353"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/372"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/396"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/1"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/21"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/42"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/62"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/80"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/91"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/102"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/113"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/126"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/207/455/151/449/138"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/151"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/173"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/184"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/151/449/195"), (some "462/154/54/453/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/0"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "461/154/207/455/173/449/150/293"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/256"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/293"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/312"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/332/293"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/207/455/173/449/353"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/372"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/396"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/1/312"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/21"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/42"), (some "462/155/229/453/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/150/293"), (some "462/155/229/453/256"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/332/293"), (some "462/155/229/453/256"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/173/449/1/312"), (some "462/155/229/453/256"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/184/449/372"), (some "462/155/246/453/150/422"), (some ⟨2017, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/184/449/0"), (some "462/155/246/453/150/427"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/207/455/184/449/150"), (some "462/155/246/453/150/427"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
