import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/245"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/247"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/249"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/251"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/254"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/255"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/256"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/259"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/260"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/264"), (some "412/153/226/405/116/241/360/416/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/266"), (some "412/153/226/405/116/241/360/417/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/267"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/268"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/270"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/276"), (some "412/153/226/405/116/241/360/423/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/278"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/280"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/282"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/283"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/284"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/285"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/288"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/292"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/293"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/294"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/295"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/297"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/301"), (some "412/153/226/405/116/0/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/369", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/283", "412/153/226/405/284", "412/153/226/405/285", "412/153/226/405/288", "412/153/226/405/292", "412/153/226/405/293", "412/153/226/405/294", "412/153/226/405/295", "412/153/226/405/297", "412/153/226/405/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/302"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/304"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/306"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/308"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/310"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/311"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/312"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/314"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/315"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/317"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/320"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/321"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/323"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/324"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/325"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/326"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/327"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/329"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/330"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/332"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/334"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/339"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/342"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/344"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/345"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/346"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/349"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/350"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/351"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/2"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/4"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/7"), (some "412/153/226/405/116"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/9"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/12"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/13"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/15"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/16"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/18"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/20"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/23"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/26"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/27"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/29"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/31"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/33"), (some "412/153/226/405/116/0/371"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/0/371", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/33"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/34"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/36"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/37"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/39"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/42"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/44"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/46"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/50"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/52"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/53"), (some "412/153/226/405/116/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/34", "412/153/226/405/36", "412/153/226/405/37", "412/153/226/405/39", "412/153/226/405/42", "412/153/226/405/44", "412/153/226/405/46", "412/153/226/405/50", "412/153/226/405/52", "412/153/226/405/53", "412/153/226/404/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/54"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/56"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/58"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/60"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/62"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/63"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/65"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/67"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/68"), (some "412/153/226/405/116/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/68"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/70"), (some "412/153/226/405/116/225/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/362", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/70"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/73"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/75"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/76"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
