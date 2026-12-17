import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/99/205/39"), (some "211/48/163/202/78/197"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/197", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/39"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/42"), (some "211/48/163/202/78/200"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/200", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/44"), (some "211/48/163/202/78/201"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/201", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/44"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/47"), (some "211/48/163/202/78/203"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/203", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/47"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/57/46"), (some "211/48/163/202/78/207"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "211/48/163/202/46/172"), (some ⟨2019, 4, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "210/48/99/205/64"), (some "211/48/163/202/46/177"), (some ⟨2019, 4, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/46/177", ⟨2019, 4, 15, by decide +kernel⟩, ⟨["210/48/99/205/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 15, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/67"), (some "211/48/163/202/46/179"), (some ⟨2019, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/48/163/202/46/179", ⟨2019, 4, 15, by decide +kernel⟩, ⟨["210/48/99/205/67"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/99/205/67"), (some "211/48/163/202/78/208"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/69"), (some "211/48/163/202/78/212"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/212", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/69"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/72/46"), (some "211/48/163/202/78/216"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/76"), (some "211/48/163/202/46/180"), (some ⟨2019, 4, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/46/180", ⟨2019, 4, 15, by decide +kernel⟩, ⟨["210/48/99/205/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 4, 15, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/99/205/79/0"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/46"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/78"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/99"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/118"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/130"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/143"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/155"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/168"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/1"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/79/7"), (some "211/48/163/202/78/218"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/84"), (some "211/48/163/202/78/219"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/219", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/84"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/99/204/0/198/0"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/46"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/78"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/99"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/118"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/130"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/143"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/155"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/168"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/1"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/0/198/7"), (some "211/48/163/202/78/220"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/220", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/0"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/99/204/46/198/46"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/78"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/99"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/118"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/130"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/143"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/155"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/168"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/1"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/7"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/18"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/46/198/27"), (some "211/48/163/202/78/173"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/173", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/99/204/78/198/0"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/46"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/78"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/99"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/118"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/130"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/143"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/155"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/168"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/1"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/7"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/204/78/198/18"), (some "211/48/163/202/78/178"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/178", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/204/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/99/205/57/0"), (some "211/48/107/202/46/172"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/57/78"), (some "211/48/107/202/46/172"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/58"), (some "211/48/68/202/46"), (some ⟨2019, 2, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/68/202/46", ⟨2019, 2, 14, by decide +kernel⟩, ⟨["210/48/99/205/58"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 2, 14, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/60"), (some "211/48/107/202/46/177"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "211/50/33/202/99/172"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "210/48/118/205/46"), (some "211/50/33/202/99/177"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/78"), (some "211/50/33/202/99/179"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/99"), (some "211/50/33/202/99/180"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/118"), (some "211/50/33/202/99/181"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/130"), (some "211/50/33/202/99/182"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/143"), (some "211/50/33/202/99/183"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/155"), (some "211/50/33/202/99/184"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/118/205/168"), (some "211/50/33/202/99/185"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/1"), (some "211/50/33/202/99/190"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/7"), (some "211/50/33/202/99/191"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/18"), (some "211/50/33/202/99/192"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/27"), (some "211/50/33/202/99/193"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/32"), (some "211/50/33/202/99/194"), (some ⟨2021, 2, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "210/48/118/205/0/118"), (some "211/48/28/202/46/0/172"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/0/130"), (some "211/48/28/202/46/0/172"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/46"), (some "211/48/28/202/46/46/177"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/46"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/78"), (some "211/48/28/202/46/46/179"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/118/205/78"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/99"), (some "211/48/28/202/46/46/180"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/99"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/118"), (some "211/48/28/202/46/46/181"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/118"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/130"), (some "211/48/28/202/46/46/182"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/130"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/143"), (some "211/48/28/202/46/46/183"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/143"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/155"), (some "211/48/28/202/46/46/184"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/155"), (some "211/48/28/202/46/78"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/118/205/168"), (some "211/48/28/202/46/46/185"), (some ⟨2019, 10, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
