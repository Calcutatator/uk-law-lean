import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/256/298/84"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/92"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/99"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/105"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/113"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/129"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/130"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/131"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/134"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/138"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/139"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/140"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/256/298/143"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/145"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/148"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/150"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/256/298/152"), (some "311/114/237/275/112/0/278"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/278", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/0"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/112"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/147"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/172"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/197"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/212"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/223"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/1/298/240"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/256"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/1"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/15"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/26"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/38"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/52"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/69"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/84"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/92"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/99"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/105"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/1/298/113"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/129"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/130"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/131"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/134"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/138"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/139"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/140"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/143"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/145"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/148"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/150"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/1/298/152"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/157"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/159"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/161"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/163"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/1/298/166"), (some "311/114/237/275/112/0/279"), (some ⟨2015, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/237/275/112/0/279", ⟨2015, 3, 20, by decide +kernel⟩, ⟨["310/114/112/304/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "310/114/112/304/15/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/15/298/223"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/240"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/256"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/1"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/15"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/26"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/38"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/52"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/69"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/84"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/92"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/99"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/15/298/105"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/113"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/129"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/130"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/15/298/131"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/223"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/26/298/240"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/256"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/1"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/15"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/26"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/38"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/52"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/69"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/26/298/84"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/38/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/38/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/38/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
