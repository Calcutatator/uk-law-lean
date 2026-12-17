import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "309/114/112/305/112"), (some "311/114/64/275/112"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/15/112"), (some "311/121/226/275/112"), (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/121/226/275/112", ⟨2022, 6, 29, by decide +kernel⟩, ⟨["310/114/112/305/15/112", "310/114/112/305/15/147", "310/114/112/305/15/197"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/15/147"), (some "311/121/226/275/112"), (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/121/226/275/112", ⟨2022, 6, 29, by decide +kernel⟩, ⟨["310/114/112/305/15/112", "310/114/112/305/15/147", "310/114/112/305/15/197"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/15/197"), (some "311/121/226/275/112"), (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/121/226/275/112", ⟨2022, 6, 29, by decide +kernel⟩, ⟨["310/114/112/305/15/112", "310/114/112/305/15/147", "310/114/112/305/15/197"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/131"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/134"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/138"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/139"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/140"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/143"), (some "311/114/63/275/112/273"), (some ⟨2015, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/145"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/148"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/150/0"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/150/112"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/150/147"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/150/172"), (some "311/116/104/275/147/112"), (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/150/197"), none, (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/150/212/273"), none, (some ⟨2017, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/152"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/157"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/159"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/161"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/163"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/166"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/168"), none, (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/171"), (some "311/114/237/275/112/0/277"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/277", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/305/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/305/173"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/176"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/180"), (some "311/114/97/275/147/273"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/97/275/147/273", ⟨2015, 10, 26, by decide +kernel⟩, ⟨["310/114/112/305/180"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/305/183"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/185"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/187"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/191"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/192"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/193"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/195"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/198"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/199"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/202"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/204"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/206"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/207"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/208"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/209"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/210"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/213"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/214"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/216"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/217"), (some "311/115/227/275/147/273"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/115/227/275/147/273", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/217"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/218"), (some "311/115/227/275/147/277"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/115/227/275/147/277", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/218"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/219"), (some "311/117/230/275/112"), (some ⟨2018, 6, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/220"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/221/0"), (some "311/115/255/275/112/273"), (some ⟨2016, 9, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/115/255/275/112/273", ⟨2016, 9, 9, by decide +kernel⟩, ⟨["310/114/112/305/221/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/221/0"), (some "311/115/255/275/147/273"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/221/112"), (some "311/115/255/275/147/277"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/115/255/275/147/277", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["310/114/112/305/221/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/305/221/147"), (some "311/115/255/275/112/277"), (some ⟨2016, 9, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/115/255/275/112/277", ⟨2016, 9, 9, by decide +kernel⟩, ⟨["310/114/112/305/221/147"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 9, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/305/222"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/224"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/225"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/228"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/229"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/231"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/233"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/235"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/236"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/238"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/239"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/241"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/243"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/245"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/247"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/248/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/248/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/248/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/248/172"), (some "311/115/227/275/147/278"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/115/227/275/147/278", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/248/172", "310/114/112/305/248/197", "310/114/112/305/248/212"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/248/197"), (some "311/115/227/275/147/278"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/115/227/275/147/278", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/248/172", "310/114/112/305/248/197", "310/114/112/305/248/212"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/248/212"), (some "311/115/227/275/147/278"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/115/227/275/147/278", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/248/172", "310/114/112/305/248/197", "310/114/112/305/248/212"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/251"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/252"), (some "311/115/227/275/147/279"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/115/227/275/147/279", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/252"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/254"), (some "311/115/227/275/147/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/115/227/275/147/280", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/254"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/257"), (some "311/115/227/275/147/281"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/115/227/275/147/281", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/112/305/257"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/112/305/259"), (some "311/114/97/275/147/277/284"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/261"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/0/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/223"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/240"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/256"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/1"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/15"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/26"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/0/298/38"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
