import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/196/0"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/155"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/270"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/325"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/342"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/363"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/378"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/396"), (some "495/163/22/483/155/433"), (some ⟨2026, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/196/416"), (some "495/163/22/483/155/439"), (some ⟨2027, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/197"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/198"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/199"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/200"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/201"), (some "495/161/3/483/155/433"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/433", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/201", "494/160/352/486/193"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/201"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/202"), (some "495/161/3/483/155/439"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"495/161/3/483/155/439", ⟨2024, 11, 1, by decide +kernel⟩, ⟨["494/160/352/487/202"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/487/202"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/203"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/205"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/206"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/207"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/208"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/209"), (some "494/160/352/487/221/416/433"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/487/210"), (some "494/160/352/487/221/416/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/416/439", ⟨2023, 12, 26, by decide +kernel⟩, ⟨["494/160/352/487/191", "494/160/352/487/195", "494/160/352/487/197", "494/160/352/487/198", "494/160/352/487/200", "494/160/352/487/203", "494/160/352/487/205", "494/160/352/487/206", "494/160/352/487/207", "494/160/352/487/208", "494/160/352/487/210"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 12, 26, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/487/211"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/212"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/213"), (some "494/160/352/487/221/1/439"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/487/214"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/216"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/217"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/218"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/219"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/220"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/221"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/487/222"), (some "494/160/352/487/221/1/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"494/160/352/487/221/1/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/211", "494/160/352/487/212", "494/160/352/487/214", "494/160/352/487/216", "494/160/352/487/217", "494/160/352/487/218", "494/160/352/487/219", "494/160/352/487/220", "494/160/352/487/221", "494/160/352/487/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "494/160/352/486/0/477/0"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/0/477/155"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/0/477/270"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/0/477/325"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/155/477/0"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/155"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/270"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/325"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/342"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/363"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/378"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/396"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/416"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/155/477/1"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/20"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/155/477/40"), (some "494/160/352/487/221/155/433"), (some ⟨2023, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"494/160/352/487/221/155/433", ⟨2023, 10, 26, by decide +kernel⟩, ⟨["494/160/352/487/237", "494/160/352/487/334"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "494/160/352/486/270/477/0"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/155"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/270"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/325"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/342"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/363"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/378"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/396"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/416"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/270/477/1"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/20"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/40"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/270/477/64"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/189"), (some "495/160/83/483/378/433"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/190"), (some "495/160/83/483/378/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/191"), (some "495/160/83/483/378/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/192"), (some "495/160/83/483/378/439"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/189"), (some "495/160/83/483/396"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/194"), (some "495/160/83/483/396"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/180"), (some "494/160/352/487/221/155/439/457/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/185"), (some "494/160/352/487/221/155/439/457/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/186"), (some "494/160/352/487/221/155/439/457/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/187"), (some "494/160/352/487/221/155/439/457/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/189"), (some "494/160/352/487/221/155/439/458"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/325/477/190"), (some "494/160/352/487/221/155/439/458"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/325/477/191"), (some "494/160/352/487/221/155/439/458"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/325/477/192"), (some "494/160/352/487/221/155/439/458"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/325/477/194"), (some "494/160/352/487/221/155/439/458"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "494/160/352/486/325/477/0"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/155"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/270"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/325"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/342"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "494/160/352/486/325/477/363"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/378"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/396"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/416"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/1"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/20"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/40"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/64"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/81"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/97"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/109"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "494/160/352/486/325/477/122"), (some "494/160/352/487/221/155/442"), (some ⟨2023, 12, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
