import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/456/191"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/192"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/192"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/193"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/193"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/194"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/194"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/196"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/196"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/197"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/197"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/198"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/456/198"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/199"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/199"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/200"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/200"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/201"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/201"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/202"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/202/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/202/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/202/256"), none, (some ⟨2016, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/202/293"), none, (some ⟨2016, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/456/203"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/203"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/204"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/204"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/205"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/205"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/206"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/208"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/208"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/209"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/456/209"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/210"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/456/210"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/456/211"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/212"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/213"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/214"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/215"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/216"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/217"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/220"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/221"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/222"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/223"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/456/224"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/225"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/226"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/227"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/456/228"), (some "424/154/0/456/227/0"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/0/456/227/0", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/0/450/21", "424/154/0/456/211", "424/154/0/456/212", "424/154/0/456/213", "424/154/0/456/214", "424/154/0/456/215", "424/154/0/456/216", "424/154/0/456/217", "424/154/0/456/220", "424/154/0/456/221", "424/154/0/456/222", "424/154/0/456/223", "424/154/0/456/224", "424/154/0/456/225", "424/154/0/456/226", "424/154/0/456/227", "424/154/0/456/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/0/455/0/450/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/0/450/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/0/450/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/0/450/0"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/0/450/150"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/0/450/256"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/150/449/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/353"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/372"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/396"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/1"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/21"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/42"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/62"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/150/449/80"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/0"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/150"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/256"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/293"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/312"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/332"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/353"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/372"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/396"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/1"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/102"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/0/455/150/449/113"), (some "468/161/398/425/150"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/91/1"), none, (some ⟨2016, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/113"), none, (some ⟨2016, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/0/455/150/449/0"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/150"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/256"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/293"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/312"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/332"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/353"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/372"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/0/455/150/449/396"), (some "424/154/0/456/227/150"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
