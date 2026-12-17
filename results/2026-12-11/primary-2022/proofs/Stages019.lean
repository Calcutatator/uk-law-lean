import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/227/405/219"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/221"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/223"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/226"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/227"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/228"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/229"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/230"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/231"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/232"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/234"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/237"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/227/405/240"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/242"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/243"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/244"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/245"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/247"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/249"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/251"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/254"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/255"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/256"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/259"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/227/405/260"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/264"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/266"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/267"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/268"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/270"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/276"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/278"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/280"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/282"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/283"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/284"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/227/405/285"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/288"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/292"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/0"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/148"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/225"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/241"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/258"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/281"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/300"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/316"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "411/153/0/405/331"), (some "411/153/0/405/0"), (some ⟨2022, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"411/153/0/405/0", ⟨2022, 4, 21, by decide +kernel⟩, ⟨["411/153/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 21, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "411/153/148/405/0"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/148"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/225"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/241"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/258"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/281"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/300"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/316"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/331"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/1"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/22"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/41"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "411/153/148/405/61"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "411/153/148/405/79"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/0"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/0"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/0"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/148"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/148"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/148"), (some "412/153/0/405/209/0/353"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/225"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/225"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/225"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/241"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/405/241"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/241"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/258"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/258"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/258"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/281"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/281"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/281"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/300"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/300"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/300"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/316"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/405/316"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/316"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/331"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/331"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/331"), (some "412/153/0/405/209/0/353"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/1"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/1"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/1"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/22"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/22"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/22"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/41"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
