import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/152/292/130"), (some "307/117/54/298/105/308"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/308", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/0"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/105"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/134"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/152"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/169"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/181"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/197"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/217"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/232"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/1"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/22"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/152/292/40"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/59"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/70"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/82"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/90"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/96"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/102"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/103"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/106"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/119"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/120"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/122"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/152/292/123"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/125"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/127"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/128"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/130"), (some "307/108/149/298/134/288"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/152/292/0"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/105"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/134"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/152"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/169"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/181"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/197"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/152/292/217"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/232"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/1"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/22"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/40"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/59"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/70"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/82"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/90"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/96"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/102"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/103"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/152/292/106"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/119"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/120"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/122"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/123"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/125"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/127"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/128"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/152/292/130"), (some "313/108/141/298/134/0/278"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/278", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/0"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/105"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/134"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/169/292/152"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/169"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/181"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/197"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/217"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/232"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/1"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/22"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/40"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/59"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/70"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/82"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/169/292/90"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/96"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/169/292/102"), (some "307/108/149/298/134/290"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/290", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/0"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/105"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/134"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/152"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/169"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/181"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/197"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/217"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/232"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/181/292/1"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/22"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/40"), (some "307/108/149/298/134/294"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/301/181/292/0"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/105"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/134"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/152"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/169"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/181"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/197"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/217"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/181/292/232"), (some "313/108/141/298/134/0/280"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/280", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/301/181"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
