import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"489/134/419/501/310/0", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/419/501/217", "489/134/419/501/230", "489/134/419/501/242", "489/134/419/501/256", "489/134/419/501/272", "489/134/419/501/287", "489/134/419/501/299", "489/134/419/501/310", "489/134/419/501/321"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"514/135/224/466/130", ⟨2012, 11, 16, by decide +kernel⟩, ⟨["489/134/419/501/0", "489/134/419/501/130", "489/134/419/501/271", "489/134/419/501/374", "489/134/419/501/392", "489/134/419/501/404", "489/134/419/501/419", "489/134/419/501/433", "489/134/419/501/447"], []⟩, (some [.wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"514/137/10/466/130", ⟨2014, 4, 28, by decide +kernel⟩, ⟨["489/134/419/501/1", "489/134/419/501/17", "489/134/419/501/30", "489/134/419/501/43", "489/134/419/501/54", "489/134/419/501/69", "489/134/419/501/95", "489/134/419/501/106", "489/134/419/501/117", "489/134/419/501/131", "489/134/419/501/153"], []⟩, (some [.wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"514/136/152/466/130", ⟨2013, 8, 22, by decide +kernel⟩, ⟨["489/134/419/501/164", "489/134/419/501/177", "489/134/419/501/189", "489/134/419/501/202"], []⟩, (some [.wales]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"492/135/371/466/130/515", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/500/130"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"492/135/371/466/130/464", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/130"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"492/135/371/466/130/468", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/271"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"492/135/371/466/130/470", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/374"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"492/135/371/466/130/473", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/392"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"492/135/371/466/130/475", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/404"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"492/135/371/466/130/477", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/419"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"492/135/371/466/130/478", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/433"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"492/135/371/466/130/479", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/447"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"492/135/371/466/130/480", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/1"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"492/135/371/466/130/485", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/17"], []⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"492/135/371/466/130/486", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/30"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"492/135/371/466/130/487", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/43"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"492/135/371/466/130/488", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/54"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"492/135/371/466/130/490", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/69"], []⟩, none, .whole⟩]
private def authorities20 : List StartAuthority := [⟨"492/135/371/466/130/493", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/81"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"492/135/371/466/130/494", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/95"], []⟩, none, .whole⟩]
private def authorities22 : List StartAuthority := [⟨"492/135/371/466/130/497", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/106"], []⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"492/135/371/466/130/498", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/117"], []⟩, none, .whole⟩]
private def authorities24 : List StartAuthority := [⟨"492/135/371/466/130/499", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/131"], []⟩, none, .whole⟩]
private def authorities25 : List StartAuthority := [⟨"492/135/371/466/130/503", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/153"], []⟩, none, .whole⟩]
private def authorities26 : List StartAuthority := [⟨"492/135/371/466/130/504", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/164"], []⟩, none, .whole⟩]
private def authorities27 : List StartAuthority := [⟨"492/135/371/466/130/509", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/177"], []⟩, none, .whole⟩]
private def authorities28 : List StartAuthority := [⟨"492/135/371/466/130/513", ⟨2012, 12, 1, by decide +kernel⟩, ⟨["491/134/0/501/189"], []⟩, none, .whole⟩]
private def authorities29 : List StartAuthority := [⟨"492/134/9/466/130", ⟨2011, 4, 11, by decide +kernel⟩, ⟨["491/134/271/501/0/0", "491/134/271/501/0/130", "491/134/271/501/0/374", "491/134/271/501/130", "491/134/271/501/271"], []⟩, none, .whole⟩]
private def authorities30 : List StartAuthority := [⟨"492/135/351/466/130", ⟨2012, 11, 14, by decide +kernel⟩, ⟨["491/134/374/501/0", "491/134/374/501/130", "491/134/374/501/271", "491/134/374/501/374", "491/134/374/501/392", "491/134/374/501/404", "491/134/374/501/419", "491/134/374/501/433"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities31 : List StartAuthority := [⟨"492/144/253/466/130/464", ⟨2023, 1, 2, by decide +kernel⟩, ⟨["491/134/392/501/374"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities32 : List StartAuthority := [⟨"492/144/253/466/130/468", ⟨2023, 1, 2, by decide +kernel⟩, ⟨["491/134/392/501/392"], []⟩, (some [.northernIreland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/419/501/419"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/433"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/447"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/1"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/17"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/30"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/43"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/54"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/69"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/81"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/95"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/106"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/419/501/117"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/131"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/153"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/164"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/177"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/189"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/202"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/217"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/230"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/242"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/256"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/272"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/419/501/287"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/299"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/310"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/321"), (some "489/134/419/501/310/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/0"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/130"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/271"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/374"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/392"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/404"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/419"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/433"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/419/501/447"), (some "514/135/224/466/130"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/1"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/17"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/30"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/43"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/54"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/69"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/95"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/106"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/117"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/131"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/153"), (some "514/137/10/466/130"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2014, 4, 28, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/419/501/164"), (some "514/136/152/466/130"), (some ⟨2013, 8, 22, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/177"), (some "514/136/152/466/130"), (some ⟨2013, 8, 22, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/189"), (some "514/136/152/466/130"), (some ⟨2013, 8, 22, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/419/501/202"), (some "514/136/152/466/130"), (some ⟨2013, 8, 22, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "491/134/0/500/130/495/0"), (some "492/135/371/466/130/515"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/500/130/495/130"), (some "492/135/371/466/130/515"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/500/130/495/271"), (some "492/135/371/466/130/515"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/500/130/495/374"), (some "492/135/371/466/130/515"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/130"), (some "492/135/371/466/130/464"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/271"), (some "492/135/371/466/130/468"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/374"), (some "492/135/371/466/130/470"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/392"), (some "492/135/371/466/130/473"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/0/501/404"), (some "492/135/371/466/130/475"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/419"), (some "492/135/371/466/130/477"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/433"), (some "492/135/371/466/130/478"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/447"), (some "492/135/371/466/130/479"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/1"), (some "492/135/371/466/130/480"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/17"), (some "492/135/371/466/130/485"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/30"), (some "492/135/371/466/130/486"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/43"), (some "492/135/371/466/130/487"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/54"), (some "492/135/371/466/130/488"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/69"), (some "492/135/371/466/130/490"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/81"), (some "492/135/371/466/130/493"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/95"), (some "492/135/371/466/130/494"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/0/501/106"), (some "492/135/371/466/130/497"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/117"), (some "492/135/371/466/130/498"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/131"), (some "492/135/371/466/130/499"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/153"), (some "492/135/371/466/130/503"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/164"), (some "492/135/371/466/130/504"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/177"), (some "492/135/371/466/130/509"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities27, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/0/501/189"), (some "492/135/371/466/130/513"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities28, .wholeStartAgrees, [⟨2012, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/271/501/0/130"), (some "492/134/9/466/130"), (some ⟨2011, 4, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2011, 4, 11, by decide +kernel⟩], 1),
  (⟨(some "491/134/271/501/0/374"), (some "492/134/9/466/130"), (some ⟨2011, 4, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2011, 4, 11, by decide +kernel⟩], 1),
  (⟨(some "491/134/271/501/0/0"), (some "492/134/9/466/130"), (some ⟨2011, 4, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2011, 4, 11, by decide +kernel⟩], 1),
  (⟨(some "491/134/271/501/130"), (some "492/134/9/466/130"), (some ⟨2011, 4, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2011, 4, 11, by decide +kernel⟩], 1),
  (⟨(some "491/134/271/501/271"), (some "492/134/9/466/130"), (some ⟨2011, 4, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2011, 4, 11, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "492/135/351/466/130"), (some ⟨2012, 11, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities30, .targetUnresolved, [], 8),
  (⟨(some "491/134/392/501/374"), (some "492/144/253/466/130/464"), (some ⟨2023, 1, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2023, 1, 2, by decide +kernel⟩], 1),
  (⟨(some "491/134/392/501/392"), (some "492/144/253/466/130/468"), (some ⟨2023, 1, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities32, .wholeStartAgrees, [⟨2023, 1, 2, by decide +kernel⟩], 1),
  (⟨(some "491/134/392/501/271"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/501/404"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/501/1"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/501/17/0"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/501/17/130"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/500/0/495/0"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/500/0/495/374"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/500/130"), none, (some ⟨2011, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/392/501/0"), (some "492/136/321/466/130/0"), (some ⟨2013, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 19 := by decide +kernel
