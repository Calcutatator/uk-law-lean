import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/92/466/271/468/481", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["507/134/117/500/374/495/130", "507/134/117/500/374/495/271", "507/134/117/500/374/495/374", "507/134/117/500/374/495/392", "507/134/117/500/374/495/404", "507/134/117/500/374/495/419", "507/134/117/500/374/495/433", "507/134/117/500/374/495/447", "507/134/117/500/374/495/1", "507/134/117/500/374/495/17", "507/134/117/500/374/495/30", "507/134/117/500/374/495/43"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/92/466/271/468/482", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["507/134/117/500/374/495/54", "507/134/117/500/374/495/69", "507/134/117/500/374/495/81"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/137/93/466/130", ⟨2014, 7, 24, by decide +kernel⟩, ⟨["507/134/117/501/256"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"508/136/402/466/130/464", ⟨2013, 3, 13, by decide +kernel⟩, ⟨["507/134/117/501/164"], []⟩, none, .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"508/136/402/466/130/468/480", ⟨2013, 3, 13, by decide +kernel⟩, ⟨["507/134/117/500/374/495/0"], []⟩, none, .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"508/136/402/466/130/468/481", ⟨2013, 3, 13, by decide +kernel⟩, ⟨["507/134/117/500/374/495/153", "507/134/117/500/374/495/164", "507/134/117/500/374/495/177", "507/134/117/500/374/495/189", "507/134/117/500/374/495/202", "507/134/117/500/374/495/217", "507/134/117/500/374/495/230", "507/134/117/500/374/495/242"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"508/136/402/466/130/468/482", ⟨2013, 3, 13, by decide +kernel⟩, ⟨["507/134/117/500/374/495/256", "507/134/117/500/374/495/272", "507/134/117/500/374/495/287", "507/134/117/500/374/495/299", "507/134/117/500/374/495/310", "507/134/117/500/374/495/321", "507/134/117/500/374/495/332", "507/134/117/500/374/495/343"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"508/135/417/466/130/464", ⟨2012, 3, 6, by decide +kernel⟩, ⟨["507/134/117/501/447"], []⟩, none, .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"508/135/417/466/130/468", ⟨2012, 3, 6, by decide +kernel⟩, ⟨["507/134/117/501/30"], []⟩, none, .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"508/135/417/466/130/470", ⟨2012, 3, 6, by decide +kernel⟩, ⟨["507/134/117/501/43"], []⟩, none, .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"508/134/278/466/374/464", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/501/130/0", "507/134/117/501/130/130", "507/134/117/501/130/271", "507/134/117/501/130/374", "507/134/117/501/130/447", "507/134/117/501/130/1"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"508/134/278/466/374/468", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/501/130/392"], []⟩, none, .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"508/134/278/466/374/470", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/501/130/404"], []⟩, none, .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"508/134/278/466/374/473", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/501/130/419"], []⟩, none, .qualified⟩]
private def authorities14 : List StartAuthority := [⟨"508/134/278/466/374/475", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/501/130/433"], []⟩, none, .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"508/134/278/466/271/464", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/433"], []⟩, none, .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"508/134/278/466/271/468", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/117"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"508/134/278/466/130", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/117/501/131"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"508/134/278/466/271/470", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/153"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"508/134/278/466/271/473", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/164"], []⟩, none, .qualified⟩]
private def authorities20 : List StartAuthority := [⟨"508/134/278/466/271/475", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/177", "507/134/117/501/189"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"508/134/278/466/271/477", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/217"], []⟩, none, .whole⟩]
private def authorities22 : List StartAuthority := [⟨"508/134/278/466/271/478", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/321"], []⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"508/134/278/466/271/479", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/501/332"], []⟩, none, .whole⟩]
private def authorities24 : List StartAuthority := [⟨"508/134/278/466/374/477/480", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/500/130/495/0"], []⟩, none, .qualified⟩]
private def authorities25 : List StartAuthority := [⟨"508/134/278/466/374/477/481", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/500/130/495/271/0"], []⟩, none, .qualified⟩]
private def authorities26 : List StartAuthority := [⟨"508/134/278/466/374/477/482", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/500/130/495/271/419", "507/134/117/500/130/495/271/433"], []⟩, none, .whole⟩]
private def authorities27 : List StartAuthority := [⟨"508/134/278/466/374/477/483", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/117/500/130/495/374/464", "507/134/117/500/130/495/374/473"], []⟩, none, .whole⟩]
private def authorities28 : List StartAuthority := [⟨"508/134/278/466/271/480/480", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/500/374/495/0"], []⟩, none, .qualified⟩]
private def authorities29 : List StartAuthority := [⟨"508/134/278/466/271/480/481", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/500/374/495/95"], []⟩, none, .whole⟩]
private def authorities30 : List StartAuthority := [⟨"508/134/278/466/271/480/482", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/500/374/495/106"], []⟩, none, .whole⟩]
private def authorities31 : List StartAuthority := [⟨"508/134/278/466/271/480/483", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/500/374/495/117", "507/134/117/500/374/495/131"], []⟩, none, .whole⟩]
private def authorities32 : List StartAuthority := [⟨"508/134/278/466/271/480/509", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/500/374/495/354"], []⟩, none, .whole⟩]
private def authorities33 : List StartAuthority := [⟨"508/134/278/466/271/485", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["507/134/117/500/392"], []⟩, none, .whole⟩]
private def authorities34 : List StartAuthority := [⟨"508/135/379/466/130/464", ⟨2012, 2, 18, by decide +kernel⟩, ⟨["507/134/131/501/0"], ["507/134/131/501/0/419"]⟩, (some [.england, .wales]), .remainder⟩]
private def authorities35 : List StartAuthority := [⟨"508/135/3/466/130/464", ⟨2012, 4, 4, by decide +kernel⟩, ⟨["507/134/131/501/0/419"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities36 : List StartAuthority := [⟨"508/135/379/466/130/468", ⟨2012, 2, 18, by decide +kernel⟩, ⟨["507/134/131/501/130", "507/134/131/501/271", "507/134/131/501/374", "507/134/131/501/392", "507/134/131/501/404", "507/134/131/501/419", "507/134/131/501/433"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities37 : List StartAuthority := [⟨"508/134/255/466/130/464", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/433/130"], []⟩, none, .whole⟩]
private def authorities38 : List StartAuthority := [⟨"514/135/444/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/447/0"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities39 : List StartAuthority := [⟨"508/135/379/466/130/470", ⟨2012, 2, 18, by decide +kernel⟩, ⟨["507/134/131/501/447/374", "507/134/131/501/447/392", "507/134/131/501/447/433"], []⟩, (some [.england, .wales]), .remainder⟩,
  ⟨"508/135/379/466/130/470", ⟨2012, 2, 18, by decide +kernel⟩, ⟨["507/134/131/501/447/0", "507/134/131/501/447/130", "507/134/131/501/447/419/468"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities40 : List StartAuthority := [⟨"514/135/444/466/130/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/447/130"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities41 : List StartAuthority := [⟨"514/135/444/466/130/470", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/447/271", "507/134/131/501/447/404", "507/134/131/501/447/419/464", "507/134/131/501/447/419/470"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities42 : List StartAuthority := []
private def authorities43 : List StartAuthority := [⟨"514/135/444/466/130/477", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/1/0", "507/134/131/501/1/130", "507/134/131/501/1/271", "507/134/131/501/1/392"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities44 : List StartAuthority := [⟨"508/135/379/466/130/473", ⟨2012, 2, 18, by decide +kernel⟩, ⟨["507/134/131/501/1/0", "507/134/131/501/1/130", "507/134/131/501/1/271", "507/134/131/501/1/392"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities45 : List StartAuthority := [⟨"514/135/444/466/130/478", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/1/374"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities46 : List StartAuthority := [⟨"508/135/379/466/130/475", ⟨2012, 2, 18, by decide +kernel⟩, ⟨["507/134/131/501/17", "507/134/131/501/30", "507/134/131/501/43", "507/134/131/501/54"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities47 : List StartAuthority := [⟨"508/134/255/466/130/468", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/69"], []⟩, none, .whole⟩]
private def authorities48 : List StartAuthority := [⟨"508/135/400/466/374/0/464", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/69", "507/134/131/501/81", "507/134/131/501/95", "507/134/131/501/106", "507/134/131/501/117", "507/134/131/501/131"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities49 : List StartAuthority := [⟨"508/134/255/466/130/470", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/117"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/117/500/374/495/17"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/30"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/43"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/54"), (some "508/135/92/466/271/468/482"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/69"), (some "508/135/92/466/271/468/482"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/81"), (some "508/135/92/466/271/468/482"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/256"), (some "508/137/93/466/130"), (some ⟨2014, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2014, 7, 24, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/164"), (some "508/136/402/466/130/464"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/500/374/495/0"), (some "508/136/402/466/130/468/480"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/500/374/495/153"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/164"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/177"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/117/500/374/495/189"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/202"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/217"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/230"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/242"), (some "508/136/402/466/130/468/481"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/256"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/272"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/287"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/299"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/310"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/321"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/332"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/117/500/374/495/343"), (some "508/136/402/466/130/468/482"), (some ⟨2013, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/447"), (some "508/135/417/466/130/464"), (some ⟨2012, 3, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities7, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/30"), (some "508/135/417/466/130/468"), (some ⟨2012, 3, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities8, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/43"), (some "508/135/417/466/130/470"), (some ⟨2012, 3, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities9, .remainderStartAgrees, [], 1),
  (⟨none, (some "508/134/278/466/374/464"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .targetUnresolved, [], 1),
  (⟨(some "507/134/117/501/130/392"), (some "508/134/278/466/374/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/501/130/404"), (some "508/134/278/466/374/470"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/501/130/419"), (some "508/134/278/466/374/473"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/501/130/433"), (some "508/134/278/466/374/475"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/501/433"), (some "508/134/278/466/271/464"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities15, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/117"), (some "508/134/278/466/271/468"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/131"), (some "508/134/278/466/130"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/117/501/153"), (some "508/134/278/466/271/470"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/164"), (some "508/134/278/466/271/473"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/501/177"), (some "508/134/278/466/271/475"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/189"), (some "508/134/278/466/271/475"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/217"), (some "508/134/278/466/271/477"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/321"), (some "508/134/278/466/271/478"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/501/332"), (some "508/134/278/466/271/479"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/130/495/0"), (some "508/134/278/466/374/477/480"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/130/495/271/0"), (some "508/134/278/466/374/477/481"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/130/495/271/419"), (some "508/134/278/466/374/477/482"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/130/495/271/433"), (some "508/134/278/466/374/477/482"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 4, 6, by decide +kernel⟩], 1),
  (⟨none, (some "508/134/278/466/374/477/483"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities27, .targetUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/117/500/374/495/0"), (some "508/134/278/466/271/480/480"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities28, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/374/495/95"), (some "508/134/278/466/271/480/481"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/106"), (some "508/134/278/466/271/480/482"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities30, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/117"), (some "508/134/278/466/271/480/483"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/131"), (some "508/134/278/466/271/480/483"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/354"), (some "508/134/278/466/271/480/509"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities32, .wholeStartAgrees, [⟨2012, 1, 3, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/392/495/0"), (some "508/134/278/466/271/485"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/392/495/130"), (some "508/134/278/466/271/485"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/392/495/271"), (some "508/134/278/466/271/485"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/392/495/374"), (some "508/134/278/466/271/485"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/392/495/392"), (some "508/134/278/466/271/485"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/0/0"), (some "508/135/379/466/130/464"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities34, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/0/130"), (some "508/135/379/466/130/464"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/0/271"), (some "508/135/379/466/130/464"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/0/374"), (some "508/135/379/466/130/464"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/0/392"), (some "508/135/379/466/130/464"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/0/404"), (some "508/135/379/466/130/464"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/0/419"), (some "508/135/3/466/130/464"), (some ⟨2012, 4, 4, by decide +kernel⟩), none, .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/130"), (some "508/135/379/466/130/468"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/271"), (some "508/135/379/466/130/468"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/374"), (some "508/135/379/466/130/468"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/392"), (some "508/135/379/466/130/468"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/404"), (some "508/135/379/466/130/468"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/419"), (some "508/135/379/466/130/468"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities36, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/433/0"), (some "508/135/379/466/130/468"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/433/130"), (some "508/134/255/466/130/464"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities37, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/0"), (some "514/135/444/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities38, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/0"), (some "508/135/379/466/130/470"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/130"), (some "514/135/444/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities40, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/130"), (some "508/135/379/466/130/470"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨none, (some "514/135/444/466/130/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities41, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/374"), (some "508/135/379/466/130/470"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/392"), (some "508/135/379/466/130/470"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/433"), (some "508/135/379/466/130/470"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/447/419/468"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities42, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/447/419/468"), (some "508/135/379/466/130/470"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities39, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "514/135/444/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities43, .targetUnresolved, [], 1),
  (⟨none, (some "508/135/379/466/130/473"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities44, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/1/374"), (some "514/135/444/466/130/478"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities45, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/17"), (some "508/135/379/466/130/475"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .whole⟩, authorities46, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/30"), (some "508/135/379/466/130/475"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .whole⟩, authorities46, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/43"), (some "508/135/379/466/130/475"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .whole⟩, authorities46, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/54"), (some "508/135/379/466/130/475"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .whole⟩, authorities46, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/69"), (some "508/134/255/466/130/468"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities47, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/81"), (some "508/135/400/466/374/0/464"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities48, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/95"), (some "508/135/400/466/374/0/464"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities48, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/106"), (some "508/135/400/466/374/0/464"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities48, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/117"), (some "508/134/255/466/130/470"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities49, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
