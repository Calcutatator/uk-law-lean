import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/331"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "412/153/232/405/327/225/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/405/1/0", "412/153/232/405/1/281", "412/153/232/405/1/300", "412/153/232/405/1/316"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "412/153/232/405/22"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/41"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/61"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/79"), (some "412/153/232/405/327/241/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/93"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/104"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/115"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/126"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/137"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/149"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/165"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/176"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/187"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/198"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/209"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/218"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/219"), (some "412/153/232/405/327/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/221"), (some "412/153/232/405/327/258/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/221"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/223"), (some "412/153/232/405/327/258/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "412/153/232/405/327/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/362", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/226/0", "412/153/232/405/226/148", "412/153/232/405/226/241", "412/153/232/405/226/258", "412/153/232/405/226/281"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "412/153/232/405/227"), (some "412/153/232/405/327/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/227", "412/153/232/405/228", "412/153/232/405/229", "412/153/232/405/230", "412/153/232/405/231", "412/153/232/405/232", "412/153/232/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/228"), (some "412/153/232/405/327/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/227", "412/153/232/405/228", "412/153/232/405/229", "412/153/232/405/230", "412/153/232/405/231", "412/153/232/405/232", "412/153/232/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/229"), (some "412/153/232/405/327/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/227", "412/153/232/405/228", "412/153/232/405/229", "412/153/232/405/230", "412/153/232/405/231", "412/153/232/405/232", "412/153/232/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/230"), (some "412/153/232/405/327/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/227", "412/153/232/405/228", "412/153/232/405/229", "412/153/232/405/230", "412/153/232/405/231", "412/153/232/405/232", "412/153/232/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/231"), (some "412/153/232/405/327/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/227", "412/153/232/405/228", "412/153/232/405/229", "412/153/232/405/230", "412/153/232/405/231", "412/153/232/405/232", "412/153/232/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/232"), (some "412/153/232/405/327/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/227", "412/153/232/405/228", "412/153/232/405/229", "412/153/232/405/230", "412/153/232/405/231", "412/153/232/405/232", "412/153/232/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/234"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/237"), (some "412/153/232/405/327/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/227", "412/153/232/405/228", "412/153/232/405/229", "412/153/232/405/230", "412/153/232/405/231", "412/153/232/405/232", "412/153/232/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/240"), (some "412/153/232/405/327/258/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/242"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/243"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/244"), (some "412/153/232/405/327/241/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/245"), (some "412/153/232/405/327/241/365"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/247"), (some "412/153/232/405/327/258/369"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/369", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/247"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/249"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/251"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/254"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/255"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/256/0"), (some "412/153/232/405/327/258/371"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/371", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/256/0", "412/153/232/405/256/148", "412/153/232/405/256/225", "412/153/232/405/256/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/256/148"), (some "412/153/232/405/327/258/371"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/371", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/256/0", "412/153/232/405/256/148", "412/153/232/405/256/225", "412/153/232/405/256/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/256/225"), (some "412/153/232/405/327/258/371"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/371", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/256/0", "412/153/232/405/256/148", "412/153/232/405/256/225", "412/153/232/405/256/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/256/241"), (some "412/153/232/405/327/258/371"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/371", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/256/0", "412/153/232/405/256/148", "412/153/232/405/256/225", "412/153/232/405/256/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/259"), (some "412/153/232/405/327/241/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/260"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/264"), (some "412/153/232/405/327/241/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/266"), (some "412/153/232/405/327/241/371"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/267"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/268"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/270"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/276"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/278"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/280"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/282"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/283"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/284"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/285"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/288"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/292"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/293"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/294"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/295"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/297"), (some "412/153/232/405/327/241/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/301"), (some "412/153/232/405/327/225/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/405/301", "412/153/232/405/302", "412/153/232/405/306"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/302"), (some "412/153/232/405/327/225/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/405/301", "412/153/232/405/302", "412/153/232/405/306"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/304"), (some "412/153/232/405/327/258/373"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/373", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/304", "412/153/232/405/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/306"), (some "412/153/232/405/327/225/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/405/301", "412/153/232/405/302", "412/153/232/405/306"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/308"), (some "412/153/232/405/327/258/373"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/373", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/304", "412/153/232/405/308"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/310"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/311"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/312"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/314"), (some "412/153/232/405/327/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/258/375", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/232/405/314"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/315"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/317"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/320"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/321"), (some "412/153/232/405/327/241/375"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/323"), (some "412/153/232/405/327/225/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/396/300", "412/153/232/405/323", "412/153/232/405/324", "412/153/232/405/325", "412/153/232/405/326", "412/153/232/405/327", "412/153/232/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/324"), (some "412/153/232/405/327/225/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/396/300", "412/153/232/405/323", "412/153/232/405/324", "412/153/232/405/325", "412/153/232/405/326", "412/153/232/405/327", "412/153/232/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/325"), (some "412/153/232/405/327/225/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/396/300", "412/153/232/405/323", "412/153/232/405/324", "412/153/232/405/325", "412/153/232/405/326", "412/153/232/405/327", "412/153/232/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/326"), (some "412/153/232/405/327/225/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/396/300", "412/153/232/405/323", "412/153/232/405/324", "412/153/232/405/325", "412/153/232/405/326", "412/153/232/405/327", "412/153/232/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/327"), (some "412/153/232/405/327/225/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/396/300", "412/153/232/405/323", "412/153/232/405/324", "412/153/232/405/325", "412/153/232/405/326", "412/153/232/405/327", "412/153/232/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/329"), (some "412/153/232/405/327/225/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/232/405/327/225/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/232/396/300", "412/153/232/405/323", "412/153/232/405/324", "412/153/232/405/325", "412/153/232/405/326", "412/153/232/405/327", "412/153/232/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/404/0/395/0"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/404/0/395/148"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/0/395/225"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/0/395/241"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/148"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/225/395/0"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/225/395/148"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/225/395/225"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/225/395/241"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/225/395/258"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/225/395/281"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/225/395/300"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/404/241/395/0"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
