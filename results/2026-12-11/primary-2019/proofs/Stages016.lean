import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/118/205/168"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/1"), (some "211/48/28/202/46/46/190"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/1"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/7"), (some "211/48/28/202/46/46/191"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/7"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/18"), (some "211/48/28/202/46/46/192"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/18"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/27"), (some "211/48/28/202/46/46/193"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/27"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/32"), (some "211/48/28/202/46/46/194"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/32"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/36"), (some "211/48/28/202/46/0/177"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/118/205/38"), (some "211/48/28/202/46/0/179"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "211/48/28/202/46/46/172"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "210/48/143/205/0/0"), (some "211/49/122/202/46/172"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/0/118"), (some "211/49/122/202/46/172"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/0/46"), (some "211/49/122/202/46/172"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/0/78"), (some "211/49/122/202/46/172"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/0/99"), (some "211/49/122/202/46/172"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/46/0"), (some "211/49/122/202/46/177"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/46/46"), (some "211/49/122/202/46/177"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/46/78"), (some "211/49/122/202/46/177"), (some ⟨2020, 5, 20, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/0/0"), (some "211/48/25/202/46/172/177"), (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/143/205/0/118"), (some "211/48/25/202/46/172/177"), (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/143/205/46/0"), (some "211/49/164/202/46/172"), (some ⟨2020, 2, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/49/164/202/46/172", ⟨2020, 2, 6, by decide +kernel⟩, ⟨["210/48/143/205/46/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/143/205/46/0"), (some "211/48/25/202/46/179"), (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/48/25/202/46/179", ⟨2019, 10, 1, by decide +kernel⟩, ⟨["210/48/143/205/46/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/143/205/46/99"), (some "211/49/164/202/46/177"), (some ⟨2020, 2, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"211/49/164/202/46/177", ⟨2020, 2, 6, by decide +kernel⟩, ⟨["210/48/143/205/46/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 2, 6, by decide +kernel⟩], 1),
  (⟨(some "210/48/143/205/46/118"), (some "211/48/25/202/46/180"), (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"211/48/25/202/46/180", ⟨2019, 10, 1, by decide +kernel⟩, ⟨["210/48/143/205/46/118", "210/48/143/205/46/130", "210/48/143/205/46/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/143/205/46/130"), (some "211/48/25/202/46/180"), (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"211/48/25/202/46/180", ⟨2019, 10, 1, by decide +kernel⟩, ⟨["210/48/143/205/46/118", "210/48/143/205/46/130", "210/48/143/205/46/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/143/205/46/143"), (some "211/48/25/202/46/180"), (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"211/48/25/202/46/180", ⟨2019, 10, 1, by decide +kernel⟩, ⟨["210/48/143/205/46/118", "210/48/143/205/46/130", "210/48/143/205/46/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/0"), (some "211/53/138/202/46/172"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/172", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/46"), (some "211/53/138/202/46/177"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/177", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/78"), (some "211/53/138/202/46/179"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/179", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/99"), (some "211/53/138/202/46/180"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/180", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/118"), (some "211/53/138/202/46/181"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/181", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/118"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/130"), (some "211/53/138/202/46/182"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/182", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/155/205/143"), (some "211/53/138/202/46/183"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/183", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/155"), (some "211/53/138/202/46/184"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/155/205/1"), (some "211/53/138/202/46/185"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/185", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/155/205/7"), (some "211/53/138/202/46/190"), (some ⟨2024, 5, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/53/138/202/46/190", ⟨2024, 5, 20, by decide +kernel⟩, ⟨["210/48/155/205/7"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 20, by decide +kernel⟩], 1),
  (⟨(some "210/48/168/205/0"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/46"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/78"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/99"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/118"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/130"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/143"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/155"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/168/205/168"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/1"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/7"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/18"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/27"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/168/205/32"), (some "211/49/67/202/46"), (some ⟨2020, 1, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/110/0"), (some "206/52/146/202/46/0/172"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/110/99"), (some "206/52/146/202/46/0/172"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/110/46"), (some "206/52/146/202/46/0/172"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/110/78"), (some "206/52/146/202/46/0/172"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/113/0"), (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/113/46"), (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/113/78"), (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/113/99"), (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/113/118"), (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/113/130"), (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/113/143"), (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "206/52/146/202/46/0/177"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/27"), (some "206/52/146/202/46/0/179"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/114/32"), (some "206/52/146/202/46/0/179"), (some ⟨2023, 3, 27, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/130"), (some "195/51/61/175/46"), (some ⟨2022, 10, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/0"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/46"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/78"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/99"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/118"), (some "206/49/102/202/46/172"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/102/202/46/172", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/118"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/205/130"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/130"), (some "206/51/37/202/46/172"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/51/37/202/46/172", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/130"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/143"), (some "206/49/102/202/46/177"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/102/202/46/177", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/205/1"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/7"), (some "206/49/102/202/46/179"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/102/202/46/179", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/7"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/205/27/118"), (some "206/49/102/202/46/180"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/102/202/46/180", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/27/118"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 1, by decide +kernel⟩], 1),
  (⟨none, none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "210/48/39/205/32/143"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/32/155"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/36"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/38"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/39/0"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/39/46"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/39/78"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/39/99"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/39/118"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/39/130"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/42/130"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/42/143"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/44/118"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/44/130"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/47"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
