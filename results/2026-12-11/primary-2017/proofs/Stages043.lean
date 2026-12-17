import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/170"), (some "307/108/149/298/134/289"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/289", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/170"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/171"), (some "307/117/54/298/105/280"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/280", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/171"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/171"), (some "307/108/149/298/134/291"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/291", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/171"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/172"), (some "307/117/54/298/105/282"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/282", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/172"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/172"), (some "307/107/209/298/134/271"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/134/271", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["306/107/135/302/172"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/173"), (some "307/108/149/298/134/295"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/295", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/173"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/174"), (some "307/117/54/298/105/284"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/284", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/174"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/174"), (some "307/108/149/298/134/297"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/174"), (some "307/107/209/298/134/273"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/175"), (some "307/117/54/298/105/286"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/286", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/175"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/175"), (some "307/108/149/298/134/300"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/300", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/175"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/176"), (some "307/117/54/298/105/289"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/289", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/176"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/176"), (some "307/108/149/298/134/304"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/176"), (some "307/107/209/298/134/278"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/178"), (some "307/117/54/298/105/291"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/291", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/178"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/178"), (some "307/108/149/298/134/305"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/305", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/178"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/179"), (some "307/117/54/298/105/295"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/295", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/179"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/179"), (some "307/108/149/298/134/308"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/308", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/179"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/180"), (some "307/117/54/298/105/297"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/297", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/180"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/180"), (some "307/108/149/298/134/312"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/312", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/180"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/182"), (some "307/117/54/298/105/300"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/300", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/182"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/182"), (some "307/107/209/298/134/280"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/134/280", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["306/107/135/302/182"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/184"), (some "307/108/149/298/134/314"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/314", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/184"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/185"), (some "307/117/54/298/105/304"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/304", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/185"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/185"), (some "307/108/149/298/134/315"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/185"), (some "307/107/209/298/134/282"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/187"), (some "307/117/54/298/105/305"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/305", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/187"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/187"), (some "307/108/149/298/134/316"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/316", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/187"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/188"), (some "307/108/149/298/134/255"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/188"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/189"), (some "307/108/149/298/134/260"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/189"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/190"), (some "307/108/149/298/134/262"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/190"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/192"), (some "307/108/149/298/134/264"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/192"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/193"), (some "307/108/149/298/134/266"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/193"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/195"), (some "307/108/149/298/134/268"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/195"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/198"), (some "307/108/149/298/134/270"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/198"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/198"), (some "307/107/209/298/134/284"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/199"), (some "307/108/149/298/134/272"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/199"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/200"), (some "307/108/149/298/134/274"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/200"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/203"), (some "307/108/149/298/134/279"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/203"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/205"), (some "307/107/209/298/105/295"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/295", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/205"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/206"), (some "313/108/141/298/134/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/208"), (some "307/107/209/298/105/297"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/297", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/208"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/211"), (some "307/107/209/298/105/300"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/300", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/211"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/213"), (some "307/107/209/298/105/304"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/304", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/213"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨none, (some "307/108/149/298/134/281"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "307/107/209/298/105/305"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/135/302/216/134"), (some "307/108/149/298/134/281"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/218"), (some "307/108/149/298/134/283"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/218"), (some "307/107/209/298/134/286"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/220"), (some "307/108/149/298/134/285"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/220"), (some "307/107/209/298/105/308"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/105/308", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/220"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/228"), (some "307/107/209/298/105/312"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/312", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/230"), (some "306/107/135/302/38/134"), (some ⟨2020, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"306/107/135/302/38/134", ⟨2020, 6, 1, by decide +kernel⟩, ⟨["306/107/135/302/230"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/237"), (some "307/107/209/298/105/314"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/314", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨none, (some "307/107/209/298/105/315"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/135/302/245"), (some "307/107/209/298/105/316"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/316", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/251"), (some "307/107/209/298/105/255"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/255", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/251"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/252"), (some "307/112/36/298/105"), (some ⟨2021, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/112/36/298/105", ⟨2021, 10, 29, by decide +kernel⟩, ⟨["306/107/135/302/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 29, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/2"), (some "307/107/209/298/105/260"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/260", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/2"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/3"), (some "307/107/209/298/105/262"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/262", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/3"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/5"), (some "307/107/209/298/152"), (some ⟨2018, 10, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/209/298/152", ⟨2018, 10, 1, by decide +kernel⟩, ⟨["306/107/135/302/5"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/9"), (some "307/107/209/298/105/264"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/264", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/9"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/11"), (some "307/108/149/298/105"), (some ⟨2018, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/105", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["306/107/135/302/11"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/14"), (some "307/107/209/298/105/266"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/105/266", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/14"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/18"), (some "307/107/209/298/105/268"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/268", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/18"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/21"), (some "307/107/209/298/105/270"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/270", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/21"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/23"), (some "307/107/209/298/105/272"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/272", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/23"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/24/217"), (some "307/108/186/298/105"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/108/186/298/105", ⟨2018, 5, 25, by decide +kernel⟩, ⟨["306/107/135/302/24/217", "306/107/135/302/24/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 25, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/24/232"), (some "307/108/186/298/105"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/108/186/298/105", ⟨2018, 5, 25, by decide +kernel⟩, ⟨["306/107/135/302/24/217", "306/107/135/302/24/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 5, 25, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/29"), (some "307/111/198/298/105"), (some ⟨2020, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/111/198/298/105", ⟨2020, 8, 1, by decide +kernel⟩, ⟨["306/107/135/302/29"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/301/0"), (some "307/107/57/298/105/259"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .remainder⟩, [⟨"307/107/57/298/105/259", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/0"), (some "307/107/27/298/105"), (some ⟨2017, 11, 22, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/0"), (some "307/107/209/298/105/274"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/105/292/0"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/105/292/105"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/134"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/152"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/169"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/181"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/197"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/217"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/232"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/1"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/22"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/40"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/105/292/59"), (some "307/107/57/298/105/261"), (some ⟨2017, 12, 28, by decide +kernel⟩), none, .whole⟩, [⟨"307/107/57/298/105/261", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/301/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
