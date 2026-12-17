import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/244"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/245"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/247"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/249"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/251"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/254"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/255"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/256"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/259"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/260"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/264"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/266"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/267"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/268"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/270"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/276"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/278"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/280"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/282"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/283"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/284"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/285"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/288"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/292"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/293"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/294"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/295"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/297"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/301"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/302"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/304"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/306"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/308"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/310"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/311"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/312"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/314"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/315"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/317"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/320"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/321"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/323"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/324"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/325"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/326"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/327"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/329"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/330"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/332"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/334"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/339"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/342"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/344"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/345"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/346"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/349"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/350"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/351"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/2"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/4"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/7"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/9"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/12"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/13"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/15"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/16"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/18"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/20"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/23"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/26"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/27"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/29"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/31"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/33"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/34"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/36"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/37"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/39"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/42"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/44"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/46"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/50"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/52"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/53"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/54"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/56"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/58"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/60"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/62"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/63"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/65"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/67"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/68"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/70"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/73"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/75"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
