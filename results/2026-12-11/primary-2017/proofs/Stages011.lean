import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/195"), (some "313/115/241/257/105/0/265"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/195"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/198"), (some "313/115/51/257/105/284"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/284", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/198"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/198"), (some "313/115/241/257/105/0/267"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/198"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/199"), (some "313/115/51/257/105/286"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/286", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/199"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/199"), (some "313/115/241/257/105/0/269"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/199"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/200"), (some "313/115/51/257/105/289"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/289", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/200"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/200"), (some "313/115/241/257/105/0/271"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/200"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/203"), (some "313/115/51/257/105/291"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/291", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/203"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/203"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/205"), (some "313/115/51/257/105/295"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/295", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/205"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/205"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/206"), (some "313/115/51/257/105/297"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/297", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/206"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/206"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/208"), (some "313/115/51/257/105/300"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/300", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/208"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/208"), (some "313/115/241/257/105/0/273"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/208"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/211"), (some "313/115/51/257/134/259"), (some ⟨2025, 8, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/134/259", ⟨2025, 8, 29, by decide +kernel⟩, ⟨["256/107/105/302/211"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/211"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/213"), (some "313/115/51/257/105/304"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/304", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/213"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/213"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/216"), (some "313/115/51/257/105/305"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/305", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/216"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/216"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/218"), (some "313/115/51/257/105/308"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/308", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/218"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/218"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/220"), (some "313/115/51/257/105/312"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/312", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/220"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/220"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/221"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/0"), (some "313/115/51/257/134/261"), (some ⟨2025, 8, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/134/261", ⟨2025, 8, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/0", "256/107/105/302/221/105", "256/107/105/302/221/134", "256/107/105/302/221/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/105"), (some "313/115/51/257/134/261"), (some ⟨2025, 8, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/134/261", ⟨2025, 8, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/0", "256/107/105/302/221/105", "256/107/105/302/221/134", "256/107/105/302/221/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/134"), (some "313/115/51/257/134/261"), (some ⟨2025, 8, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/134/261", ⟨2025, 8, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/0", "256/107/105/302/221/105", "256/107/105/302/221/134", "256/107/105/302/221/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/152"), (some "313/115/51/257/134/261"), (some ⟨2025, 8, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/134/261", ⟨2025, 8, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/0", "256/107/105/302/221/105", "256/107/105/302/221/134", "256/107/105/302/221/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/169"), (some "313/115/51/257/105/314"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/314", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/169", "256/107/105/302/221/181", "256/107/105/302/221/197", "256/107/105/302/221/217", "256/107/105/302/221/232"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/221/181"), (some "313/115/51/257/105/314"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/314", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/169", "256/107/105/302/221/181", "256/107/105/302/221/197", "256/107/105/302/221/217", "256/107/105/302/221/232"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/197"), (some "313/115/51/257/105/314"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/314", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/169", "256/107/105/302/221/181", "256/107/105/302/221/197", "256/107/105/302/221/217", "256/107/105/302/221/232"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/217"), (some "313/115/51/257/105/314"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/314", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/169", "256/107/105/302/221/181", "256/107/105/302/221/197", "256/107/105/302/221/217", "256/107/105/302/221/232"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/221/232"), (some "313/115/51/257/105/314"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/314", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/221/169", "256/107/105/302/221/181", "256/107/105/302/221/197", "256/107/105/302/221/217", "256/107/105/302/221/232"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/223"), (some "313/115/51/257/105/315"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/315", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/223"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/223"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/224"), (some "313/115/51/257/105/316"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/316", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/224"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/224"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/226"), (some "313/115/51/257/134/263"), (some ⟨2025, 8, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/134/263", ⟨2025, 8, 29, by decide +kernel⟩, ⟨["256/107/105/302/226"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/226"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/227"), (some "313/115/51/257/105/255"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/255", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/227"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/227"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/228"), (some "313/115/51/257/105/260"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/260", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/228"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/228"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/229"), (some "313/115/51/257/105/262"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/262", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/229"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/229"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/230"), (some "313/115/51/257/105/264"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/264", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/230"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/230"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/233"), (some "313/115/51/257/105/266"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/266", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/233"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/233"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/235"), (some "313/115/51/257/105/268"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/268", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/235"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/235"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/237"), (some "313/115/51/257/105/270"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/270", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/237"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/237"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/239"), (some "313/115/51/257/105/272"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/272", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/239"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/239"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/242"), (some "313/115/51/257/105/274"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/274", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/242"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/242"), (some "313/115/241/257/105/0/278"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/242"), (some "313/115/241/257/105/105/259"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/241/257/105/105/259", ⟨2024, 9, 13, by decide +kernel⟩, ⟨["256/107/105/302/242"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/242"), (some "313/108/0/257/105/259"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/242"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/245"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/245"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/248"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/248"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/250"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/250"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/251"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/251"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/252"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/252"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/2"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/2"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/3"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/3"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/5"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/5"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/7"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/7"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/9"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/9"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/11"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/11"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/14"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/14"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/16"), (some "313/108/0/257/105/254"), (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/16"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/18"), (some "313/116/6/257/105"), (some ⟨2025, 9, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/18"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/21"), (some "313/116/6/257/105"), (some ⟨2025, 9, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
