import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/76"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/78"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/80"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/83"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/84"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/85"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/87"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/88"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/89"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/90"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/91"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/92"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/94"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/95"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/96"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/97"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/98"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/99"), (some "389/153/126/405/105/148"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/126/405/105/148", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/126/405/105", "389/153/126/405/99", "389/153/126/405/101", "389/153/126/405/103", "389/153/126/405/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/126/405/100"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/101"), (some "389/153/126/405/105/148"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/126/405/105/148", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/126/405/105", "389/153/126/405/99", "389/153/126/405/101", "389/153/126/405/103", "389/153/126/405/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/126/405/102"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/103"), (some "389/153/126/405/105/148"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/126/405/105/148", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/126/405/105", "389/153/126/405/99", "389/153/126/405/101", "389/153/126/405/103", "389/153/126/405/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/126/405/105"), (some "389/153/126/405/105/148"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/126/405/105/148", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/126/405/105", "389/153/126/405/99", "389/153/126/405/101", "389/153/126/405/103", "389/153/126/405/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/126/405/106"), (some "389/153/126/405/105/148"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/126/405/105/148", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/126/405/105", "389/153/126/405/99", "389/153/126/405/101", "389/153/126/405/103", "389/153/126/405/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/0/395/0"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/0/395/148"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/0/395/225"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/0/395/241"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/0/395/258"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/0/395/281"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/148/395/0"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/148/395/148"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/148/395/225"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/0"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/148"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/225"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/225/395/241"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/258"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/281"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/300"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/316"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/331"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/1"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/22"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/41"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/61"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/79"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/93"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/225/395/104"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/115"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/126"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/137"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/149"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/165"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/176"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/187"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/198"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/209"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/218"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/219"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/225/395/221"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/223"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/226"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/227"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/228"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/229"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/230"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/231"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/232"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/234"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/237"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/240"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/225/395/242"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/243"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/244"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/245"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/247"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/249"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/251"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/254"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/255"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/256"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/259"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/260"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/225/395/264"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/266"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/267"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/268"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/270"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/276"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/278"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/280"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/282"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/283"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/284"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/285"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
