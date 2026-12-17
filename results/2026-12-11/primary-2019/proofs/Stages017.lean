import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/57"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/58"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/60"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/62"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/64"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/67"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/69"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/72"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/76"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/84"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/86"), none, (some ⟨2021, 7, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/88/0"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/88/0"), (some "206/49/102/202/46/181"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"206/49/102/202/46/181", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/88/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/90"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/91"), (some "206/49/102/202/46/182"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/49/102/202/46/182", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/95"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/95"), (some "206/51/37/202/46/177"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/51/37/202/46/177", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/95"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/98"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/98"), (some "206/51/37/202/46/179"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/51/37/202/46/179", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/100"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/100"), (some "206/51/37/202/46/180"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/51/37/202/46/180", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/100"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/101"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/101"), (some "206/51/37/202/46/181"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/51/37/202/46/181", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/101"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/106"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/106"), (some "206/51/37/202/46/182"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/51/37/202/46/182", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/106"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/109/0"), (some "211/50/158/202/46/172"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/172", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/109/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/110/0"), (some "211/50/158/202/46/177"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/110/99"), (some "211/50/158/202/46/177"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/110/0"), (some "211/50/158/202/46/179"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/179", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/110/99"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/110/99"), (some "211/50/158/202/46/179"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/179", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/110/99"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/110/0"), (some "211/49/35/202/46"), (some ⟨2020, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/49/35/202/46", ⟨2020, 12, 10, by decide +kernel⟩, ⟨["210/48/39/205/110/0", "210/48/39/205/110/99"], []⟩, (some [.england, .wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/110/99"), (some "211/49/35/202/46"), (some ⟨2020, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/49/35/202/46", ⟨2020, 12, 10, by decide +kernel⟩, ⟨["210/48/39/205/110/0", "210/48/39/205/110/99"], []⟩, (some [.england, .wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/110/46"), (some "211/50/158/202/46/177"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/110/78"), (some "211/50/158/202/46/177"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/112"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/113/0"), (some "206/51/37/202/46/183"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/51/37/202/46/183", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/113/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/113/0"), (some "211/50/158/202/46/180"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/180", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/113/46", "210/48/39/205/113/78", "210/48/39/205/113/99", "210/48/39/205/113/118", "210/48/39/205/113/130", "210/48/39/205/113/143", "210/48/39/205/113/155", "210/48/39/205/113/168", "210/48/39/205/113/1", "210/48/39/205/113/7", "210/48/39/205/113/36", "210/48/39/205/113/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "211/50/158/202/46/180"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/180", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/113/46", "210/48/39/205/113/78", "210/48/39/205/113/99", "210/48/39/205/113/118", "210/48/39/205/113/130", "210/48/39/205/113/143", "210/48/39/205/113/155", "210/48/39/205/113/168", "210/48/39/205/113/1", "210/48/39/205/113/7", "210/48/39/205/113/36", "210/48/39/205/113/0"], []⟩, none, .qualified⟩], .targetUnresolved, [], 1),
  (⟨(some "210/48/39/205/113/36"), (some "206/49/102/202/46/183"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/49/102/202/46/183", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/113/36"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/0"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/78"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/99"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/118"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/130"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/143"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/155"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/168"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/1"), (some "211/50/158/202/46/181"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"211/50/158/202/46/181", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/114/78", "210/48/39/205/114/99", "210/48/39/205/114/118", "210/48/39/205/114/130", "210/48/39/205/114/143", "210/48/39/205/114/155", "210/48/39/205/114/168", "210/48/39/205/114/1", "210/48/39/205/114/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/114/7"), (some "206/51/37/202/46/184"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/51/37/202/46/184", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/114/7", "210/48/39/205/114/18", "210/48/39/205/114/32"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/18"), (some "206/51/37/202/46/184"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/51/37/202/46/184", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/114/7", "210/48/39/205/114/18", "210/48/39/205/114/32"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/114/32"), (some "206/51/37/202/46/184"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"206/51/37/202/46/184", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["210/48/39/205/114/7", "210/48/39/205/114/18", "210/48/39/205/114/32"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/205/119"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/120"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/121"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/123"), (some "211/51/105/202/46/177"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/124/46"), (some "211/50/158/202/46/182"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"211/50/158/202/46/182", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/124"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "210/48/39/205/124/78"), (some "211/50/158/202/46/182"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"211/50/158/202/46/182", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/124"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "210/48/39/205/124/99"), (some "211/50/158/202/46/182"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"211/50/158/202/46/182", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/124"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨none, (some "211/50/158/202/46/182"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"211/50/158/202/46/182", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/124"], []⟩, none, .remainder⟩], .targetUnresolved, [], 1),
  (⟨(some "210/48/39/205/125/46"), (some "211/50/158/202/46/183"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"211/50/158/202/46/183", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/125"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/205/125/78"), (some "211/50/158/202/46/183"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"211/50/158/202/46/183", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/125"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨none, (some "211/50/158/202/46/183"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"211/50/158/202/46/183", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/125"], []⟩, none, .remainder⟩], .targetUnresolved, [], 1),
  (⟨(some "210/48/39/205/126"), (some "211/50/158/202/46/184"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/184", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/205/126"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/205/136/0"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/136/46"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/136/78"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/136/99"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/136/118"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/137"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/205/139"), (some "206/49/102/202/46/184"), (some ⟨2021, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"206/49/102/202/46/184", ⟨2021, 1, 1, by decide +kernel⟩, ⟨["210/48/39/205/139"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "210/48/39/205/140"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/204/0"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/39/204/46/198/0"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/204/46/198/46"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/204/46/198/78"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/204/46/198/99"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/204/46/198/118"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/204/46/198/130"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/204/46/198/143"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/204/46/198/155"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/204/46/198/168"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/39/204/46/198/1"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/204/46/198/7"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/39/204/46/198/18"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/39/204/46/198/27"), (some "211/50/158/202/46/185"), (some ⟨2021, 7, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"211/50/158/202/46/185", ⟨2021, 7, 14, by decide +kernel⟩, ⟨["210/48/39/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/60/205/0"), (some "211/49/75/202/46"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/60/205/46"), (some "211/49/75/202/46"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/60/205/78"), (some "211/49/75/202/78"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/60/205/99"), (some "211/49/75/202/78"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/57"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/58"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/60"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/62"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/64"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/67"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
