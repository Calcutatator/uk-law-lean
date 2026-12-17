import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/245"), (some "311/114/125/302/172/277"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .whole⟩, [⟨"311/114/125/302/172/277", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/245"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/261"), (some "311/115/154/302/197"), (some ⟨2016, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/115/154/302/197", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["310/114/139/305/261"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/261"), (some "311/115/154/302/212/273"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "311/115/154/302/212/277"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "310/114/139/305/262/147"), (some "311/115/154/302/212/277"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/262/147"), (some "311/114/125/302/147/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/125/302/147/277", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/139/305/262/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/263"), (some "311/115/154/302/212/278"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/266"), (some "311/115/154/302/212/279"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/266"), (some "311/114/89/302/172/273"), (some ⟨2015, 10, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/266"), (some "311/114/43/302/147/277"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/277", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/268"), (some "311/115/154/302/212/280"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/269"), (some "311/115/154/302/212/281"), (some ⟨2016, 6, 30, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/2"), (some "311/114/89/302/172/277"), (some ⟨2015, 10, 10, by decide +kernel⟩), none, .whole⟩, [⟨"311/114/89/302/172/277", ⟨2015, 10, 10, by decide +kernel⟩, ⟨["310/114/139/305/2", "310/114/139/305/3"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/3"), (some "311/114/89/302/172/277"), (some ⟨2015, 10, 10, by decide +kernel⟩), none, .whole⟩, [⟨"311/114/89/302/172/277", ⟨2015, 10, 10, by decide +kernel⟩, ⟨["310/114/139/305/2", "310/114/139/305/3"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/5"), (some "311/115/154/302/147/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .whole⟩, [⟨"311/115/154/302/147/273", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/5"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/8"), (some "311/114/89/302/172/278"), (some ⟨2015, 10, 10, by decide +kernel⟩), none, .whole⟩, [⟨"311/114/89/302/172/278", ⟨2015, 10, 10, by decide +kernel⟩, ⟨["310/114/139/305/8"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/9"), (some "311/114/89/302/112/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/278", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/9"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/10"), (some "311/114/89/302/112/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/278", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/10"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/11"), (some "311/114/89/302/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/11"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/11"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/12"), (some "311/115/154/302/147/277"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"311/115/154/302/147/277", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/12"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/12"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/13"), (some "311/114/89/302/112/280"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"311/114/89/302/112/280", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/13", "310/114/139/305/14"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/13"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/14"), (some "311/114/89/302/112/280"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"311/114/89/302/112/280", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/13", "310/114/139/305/14"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/14"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/16"), (some "311/114/89/302/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/16"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/16"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/17"), (some "311/114/89/302/112/282"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"311/114/89/302/112/282", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/17"), (some "311/114/43/302/147/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/9", "310/114/139/305/10", "310/114/139/305/11", "310/114/139/305/12", "310/114/139/305/13", "310/114/139/305/14", "310/114/139/305/16", "310/114/139/305/17", "310/114/139/304/223"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/18"), (some "311/115/154/302/147/278"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/18"), (some "311/114/89/302/112/283"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/19"), (some "311/114/89/302/112/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/284", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/19", "310/114/139/305/20", "310/114/139/305/21", "310/114/139/305/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/20"), (some "311/114/89/302/112/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/284", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/19", "310/114/139/305/20", "310/114/139/305/21", "310/114/139/305/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/21"), (some "311/114/89/302/112/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/284", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/19", "310/114/139/305/20", "310/114/139/305/21", "310/114/139/305/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/22"), (some "311/114/89/302/112/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/284", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/19", "310/114/139/305/20", "310/114/139/305/21", "310/114/139/305/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/23"), (some "311/114/89/302/112/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/289", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/23", "310/114/139/305/24", "310/114/139/305/25"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/24"), (some "311/114/89/302/112/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/289", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/23", "310/114/139/305/24", "310/114/139/305/25"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/25"), (some "311/114/89/302/112/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/114/89/302/112/289", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/23", "310/114/139/305/24", "310/114/139/305/25"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/30"), (some "311/118/244/302/172/273"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/30"), (some "311/115/6/302/172/273"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/30"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/31"), (some "311/115/6/302/172/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/31"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/32"), (some "311/118/244/302/172/277"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/32"), (some "311/115/6/302/172/278"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/32"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/33"), (some "311/115/6/302/172/279"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/33"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/34"), (some "311/118/244/302/172/278"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/34"), (some "311/115/6/302/172/280"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/34"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/44"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/49"), (some "311/114/89/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/50"), (some "311/114/89/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/51"), (some "311/114/89/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/53"), (some "311/114/89/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/55"), (some "311/114/89/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/56"), (some "311/114/89/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/58"), (some "311/114/89/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/60"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/61"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/62"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/67"), (some "311/114/125/302/112/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/125/302/112/273", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/139/305/67"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/68"), (some "311/114/43/302/112/280"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/280", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/68"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/70"), (some "311/115/154/302/147/279"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .whole⟩, [⟨"311/115/154/302/147/279", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/70"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/72"), (some "311/114/43/302/112/281"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/281", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/72"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/73"), (some "311/114/43/302/112/282"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/282", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/73"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/74"), (some "311/114/125/302/112/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/125/302/112/277", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/139/305/74", "310/114/139/305/76", "310/114/139/305/77", "310/114/139/305/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/76"), (some "311/114/125/302/112/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/125/302/112/277", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/139/305/74", "310/114/139/305/76", "310/114/139/305/77", "310/114/139/305/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/77"), (some "311/114/125/302/112/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/125/302/112/277", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/139/305/74", "310/114/139/305/76", "310/114/139/305/77", "310/114/139/305/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/78"), (some "311/114/125/302/112/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/125/302/112/277", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/139/305/74", "310/114/139/305/76", "310/114/139/305/77", "310/114/139/305/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/81"), (some "311/114/43/302/112/283"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/112/283", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/81"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/0/298/0"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/112"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/147"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/172"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/197"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/212"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/223"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/240"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/256"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/0/298/1"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/15"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/26"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/38"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/52"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/69"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/84"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/92"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/99"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/131"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/134"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/0/298/138"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
