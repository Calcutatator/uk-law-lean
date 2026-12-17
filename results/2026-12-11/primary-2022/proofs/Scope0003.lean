import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 12]], [], none, .whole⟩
private def authority1 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 12]], [], none, .whole⟩
private def authority2 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 23, 0], [201, 112, 0, 225, 134, 223, 23, 107, 200, 212], [201, 112, 0, 225, 134, 223, 23, 107, 200, 213], [201, 112, 0, 225, 134, 223, 23, 123], [201, 112, 0, 225, 134, 223, 23, 134]], [], none, .whole⟩
private def authority3 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 23, 0], [201, 112, 0, 225, 134, 223, 23, 107, 200, 212], [201, 112, 0, 225, 134, 223, 23, 107, 200, 213], [201, 112, 0, 225, 134, 223, 23, 123], [201, 112, 0, 225, 134, 223, 23, 134]], [], none, .whole⟩
private def authority4 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 34, 0], [201, 112, 0, 225, 134, 223, 34, 107, 203], [201, 112, 0, 225, 134, 223, 34, 123]], [], none, .whole⟩
private def authority5 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 34, 0], [201, 112, 0, 225, 134, 223, 34, 107, 203], [201, 112, 0, 225, 134, 223, 34, 123]], [], none, .whole⟩
private def authority6 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 0], [201, 112, 0, 225, 134, 223, 45, 117], [201, 112, 0, 225, 134, 223, 45, 119]], [], none, .whole⟩
private def authority7 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 0], [201, 112, 0, 225, 134, 223, 45, 117], [201, 112, 0, 225, 134, 223, 45, 119]], [], none, .whole⟩
private def authority8 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 1, 200], [201, 112, 0, 225, 134, 223, 45, 1, 203]], [], none, .whole⟩
private def authority9 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 1, 200], [201, 112, 0, 225, 134, 223, 45, 1, 203]], [], none, .whole⟩
private def authority10 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 12]], [], none, .whole⟩
private def authority11 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 12]], [], none, .whole⟩
private def authority12 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 23]], [], none, .whole⟩
private def authority13 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 23]], [], none, .whole⟩
private def authority14 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 34]], [], none, .whole⟩
private def authority15 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 34]], [], none, .whole⟩
private def authority16 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 45]], [], none, .whole⟩
private def authority17 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 45]], [], none, .whole⟩
private def authority18 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 56]], [], none, .whole⟩
private def authority19 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 56]], [], none, .whole⟩
private def authority20 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 66]], [], none, .whole⟩
private def authority21 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 66]], [], none, .whole⟩
private def authority22 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 76]], [], none, .whole⟩
private def authority23 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 76]], [], none, .whole⟩
private def authority24 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 87]], [], none, .whole⟩
private def authority25 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 87]], [], none, .whole⟩
private def authority26 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 107]], [], none, .whole⟩
private def authority27 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 107]], [], none, .whole⟩
private def authority28 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 108]], [], none, .whole⟩
private def authority29 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 108]], [], none, .whole⟩
private def authority30 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 114]], [], none, .whole⟩
private def authority31 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 114]], [], none, .whole⟩
private def authority32 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 115]], [], none, .whole⟩
private def authority33 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 115]], [], none, .whole⟩
private def authority34 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 116]], [], none, .whole⟩
private def authority35 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 116]], [], none, .whole⟩
private def authority36 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 118]], [], none, .whole⟩
private def authority37 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 118]], [], none, .whole⟩
private def authority38 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 134]], [], none, .whole⟩
private def authority39 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 134]], [], none, .whole⟩
private def authority40 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 156]], [], none, .whole⟩
private def authority41 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 156]], [], none, .whole⟩
private def authority42 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 167]], [], none, .whole⟩
private def authority43 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 167]], [], none, .whole⟩
private def authority44 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 178]], [], none, .whole⟩
private def authority45 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 178]], [], none, .whole⟩
private def authority46 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 189]], [], none, .whole⟩
private def authority47 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 45, 189]], [], none, .whole⟩
private def authority48 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 56, 0], [201, 112, 0, 225, 134, 223, 56, 123], [201, 112, 0, 225, 134, 223, 56, 145]], [], none, .whole⟩
private def authority49 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 56, 0], [201, 112, 0, 225, 134, 223, 56, 123], [201, 112, 0, 225, 134, 223, 56, 145]], [], none, .whole⟩
private def authority50 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 56, 156]], [], none, .whole⟩
private def authority51 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 56, 156]], [], none, .whole⟩
private def authority52 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 66, 0]], [], none, .whole⟩
private def authority53 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 66, 0]], [], none, .whole⟩
private def authority54 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 66, 123]], [], none, .whole⟩
private def authority55 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 66, 123]], [], none, .whole⟩
private def authority56 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 76]], [], none, .whole⟩
private def authority57 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 76]], [], none, .whole⟩
private def authority58 : IndexedScope := ⟨[[201, 112, 0, 225, 134, 223, 87, 0], [201, 112, 0, 225, 134, 223, 87, 156], [201, 112, 0, 225, 134, 223, 87, 178], [201, 112, 0, 225, 134, 223, 87, 189, 200], [201, 112, 0, 225, 134, 223, 87, 189, 204], [201, 112, 0, 225, 134, 223, 87, 1], [201, 112, 0, 225, 134, 223, 87, 12], [201, 112, 0, 225, 134, 223, 87, 23], [201, 112, 0, 225, 134, 223, 87, 34]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [201, 112, 0, 225, 134, 223, 12, 107], .england, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 107], .wales, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123], .england, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123], .wales, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 200], .england, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 200], .wales, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 203], .england, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 203], .wales, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 204], .england, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 204], .wales, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 206], .england, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 123, 206], .wales, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 134], .england, true, 1),
  (authority0, [201, 112, 0, 225, 134, 223, 12, 134], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 0], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 0], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 107], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 107], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 200], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 200], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 203], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 203], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 204], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 204], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 206], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 123, 206], .wales, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 134], .england, true, 1),
  (authority1, [201, 112, 0, 225, 134, 223, 12, 134], .wales, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 0], .england, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 0], .wales, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 107, 200, 212], .england, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 107, 200, 212], .wales, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 107, 200, 213], .england, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 107, 200, 213], .wales, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 123], .england, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 123], .wales, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 134], .england, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 134], .wales, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 134, 200], .england, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 134, 200], .wales, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 134, 203], .england, true, 1),
  (authority2, [201, 112, 0, 225, 134, 223, 23, 134, 203], .wales, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 0], .england, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 0], .wales, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 107, 200, 212], .england, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 107, 200, 212], .wales, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 107, 200, 213], .england, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 107, 200, 213], .wales, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 123], .england, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 123], .wales, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 134], .england, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 134], .wales, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 134, 200], .england, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 134, 200], .wales, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 134, 203], .england, true, 1),
  (authority3, [201, 112, 0, 225, 134, 223, 23, 134, 203], .wales, true, 1),
  (authority4, [201, 112, 0, 225, 134, 223, 34, 0], .england, true, 1),
  (authority4, [201, 112, 0, 225, 134, 223, 34, 0], .wales, true, 1),
  (authority4, [201, 112, 0, 225, 134, 223, 34, 107, 203], .england, true, 1),
  (authority4, [201, 112, 0, 225, 134, 223, 34, 107, 203], .wales, true, 1),
  (authority4, [201, 112, 0, 225, 134, 223, 34, 123], .england, true, 1),
  (authority4, [201, 112, 0, 225, 134, 223, 34, 123], .wales, true, 1),
  (authority5, [201, 112, 0, 225, 134, 223, 34, 0], .england, true, 1),
  (authority5, [201, 112, 0, 225, 134, 223, 34, 0], .wales, true, 1),
  (authority5, [201, 112, 0, 225, 134, 223, 34, 107, 203], .england, true, 1),
  (authority5, [201, 112, 0, 225, 134, 223, 34, 107, 203], .wales, true, 1),
  (authority5, [201, 112, 0, 225, 134, 223, 34, 123], .england, true, 1),
  (authority5, [201, 112, 0, 225, 134, 223, 34, 123], .wales, true, 1),
  (authority6, [201, 112, 0, 225, 134, 223, 45, 0], .england, true, 1),
  (authority6, [201, 112, 0, 225, 134, 223, 45, 0], .wales, true, 1),
  (authority6, [201, 112, 0, 225, 134, 223, 45, 117], .england, true, 1),
  (authority6, [201, 112, 0, 225, 134, 223, 45, 117], .wales, true, 1),
  (authority6, [201, 112, 0, 225, 134, 223, 45, 119], .england, true, 1),
  (authority6, [201, 112, 0, 225, 134, 223, 45, 119], .wales, true, 1),
  (authority7, [201, 112, 0, 225, 134, 223, 45, 0], .england, true, 1),
  (authority7, [201, 112, 0, 225, 134, 223, 45, 0], .wales, true, 1),
  (authority7, [201, 112, 0, 225, 134, 223, 45, 117], .england, true, 1),
  (authority7, [201, 112, 0, 225, 134, 223, 45, 117], .wales, true, 1),
  (authority7, [201, 112, 0, 225, 134, 223, 45, 119], .england, true, 1),
  (authority7, [201, 112, 0, 225, 134, 223, 45, 119], .wales, true, 1),
  (authority8, [201, 112, 0, 225, 134, 223, 45, 1, 200], .england, true, 1),
  (authority8, [201, 112, 0, 225, 134, 223, 45, 1, 200], .wales, true, 1),
  (authority8, [201, 112, 0, 225, 134, 223, 45, 1, 203], .england, true, 1),
  (authority8, [201, 112, 0, 225, 134, 223, 45, 1, 203], .wales, true, 1),
  (authority9, [201, 112, 0, 225, 134, 223, 45, 1, 200], .england, true, 1),
  (authority9, [201, 112, 0, 225, 134, 223, 45, 1, 200], .wales, true, 1),
  (authority9, [201, 112, 0, 225, 134, 223, 45, 1, 203], .england, true, 1),
  (authority9, [201, 112, 0, 225, 134, 223, 45, 1, 203], .wales, true, 1),
  (authority10, [201, 112, 0, 225, 134, 223, 45, 12], .england, true, 1),
  (authority10, [201, 112, 0, 225, 134, 223, 45, 12], .wales, true, 1),
  (authority11, [201, 112, 0, 225, 134, 223, 45, 12], .england, true, 1),
  (authority11, [201, 112, 0, 225, 134, 223, 45, 12], .wales, true, 1),
  (authority12, [201, 112, 0, 225, 134, 223, 45, 23], .england, true, 1),
  (authority12, [201, 112, 0, 225, 134, 223, 45, 23], .wales, true, 1),
  (authority13, [201, 112, 0, 225, 134, 223, 45, 23], .england, true, 1),
  (authority13, [201, 112, 0, 225, 134, 223, 45, 23], .wales, true, 1),
  (authority14, [201, 112, 0, 225, 134, 223, 45, 34], .england, true, 1),
  (authority14, [201, 112, 0, 225, 134, 223, 45, 34], .wales, true, 1),
  (authority15, [201, 112, 0, 225, 134, 223, 45, 34], .england, true, 1),
  (authority15, [201, 112, 0, 225, 134, 223, 45, 34], .wales, true, 1),
  (authority16, [201, 112, 0, 225, 134, 223, 45, 45], .england, true, 1),
  (authority16, [201, 112, 0, 225, 134, 223, 45, 45], .wales, true, 1),
  (authority16, [201, 112, 0, 225, 134, 223, 45, 45, 200], .england, true, 1),
  (authority16, [201, 112, 0, 225, 134, 223, 45, 45, 200], .wales, true, 1),
  (authority16, [201, 112, 0, 225, 134, 223, 45, 45, 203], .england, true, 1),
  (authority16, [201, 112, 0, 225, 134, 223, 45, 45, 203], .wales, true, 1),
  (authority17, [201, 112, 0, 225, 134, 223, 45, 45], .england, true, 1),
  (authority17, [201, 112, 0, 225, 134, 223, 45, 45], .wales, true, 1),
  (authority17, [201, 112, 0, 225, 134, 223, 45, 45, 200], .england, true, 1),
  (authority17, [201, 112, 0, 225, 134, 223, 45, 45, 200], .wales, true, 1),
  (authority17, [201, 112, 0, 225, 134, 223, 45, 45, 203], .england, true, 1),
  (authority17, [201, 112, 0, 225, 134, 223, 45, 45, 203], .wales, true, 1),
  (authority18, [201, 112, 0, 225, 134, 223, 45, 56], .england, true, 1),
  (authority18, [201, 112, 0, 225, 134, 223, 45, 56], .wales, true, 1),
  (authority19, [201, 112, 0, 225, 134, 223, 45, 56], .england, true, 1),
  (authority19, [201, 112, 0, 225, 134, 223, 45, 56], .wales, true, 1),
  (authority20, [201, 112, 0, 225, 134, 223, 45, 66], .england, true, 1),
  (authority20, [201, 112, 0, 225, 134, 223, 45, 66], .wales, true, 1),
  (authority20, [201, 112, 0, 225, 134, 223, 45, 66, 200], .england, true, 1),
  (authority20, [201, 112, 0, 225, 134, 223, 45, 66, 200], .wales, true, 1),
  (authority20, [201, 112, 0, 225, 134, 223, 45, 66, 203], .england, true, 1),
  (authority20, [201, 112, 0, 225, 134, 223, 45, 66, 203], .wales, true, 1),
  (authority21, [201, 112, 0, 225, 134, 223, 45, 66], .england, true, 1),
  (authority21, [201, 112, 0, 225, 134, 223, 45, 66], .wales, true, 1),
  (authority21, [201, 112, 0, 225, 134, 223, 45, 66, 200], .england, true, 1),
  (authority21, [201, 112, 0, 225, 134, 223, 45, 66, 200], .wales, true, 1),
  (authority21, [201, 112, 0, 225, 134, 223, 45, 66, 203], .england, true, 1),
  (authority21, [201, 112, 0, 225, 134, 223, 45, 66, 203], .wales, true, 1),
  (authority22, [201, 112, 0, 225, 134, 223, 45, 76], .england, true, 1),
  (authority22, [201, 112, 0, 225, 134, 223, 45, 76], .wales, true, 1),
  (authority22, [201, 112, 0, 225, 134, 223, 45, 76, 200], .england, true, 1),
  (authority22, [201, 112, 0, 225, 134, 223, 45, 76, 200], .wales, true, 1),
  (authority22, [201, 112, 0, 225, 134, 223, 45, 76, 203], .england, true, 1),
  (authority22, [201, 112, 0, 225, 134, 223, 45, 76, 203], .wales, true, 1),
  (authority23, [201, 112, 0, 225, 134, 223, 45, 76], .england, true, 1),
  (authority23, [201, 112, 0, 225, 134, 223, 45, 76], .wales, true, 1),
  (authority23, [201, 112, 0, 225, 134, 223, 45, 76, 200], .england, true, 1),
  (authority23, [201, 112, 0, 225, 134, 223, 45, 76, 200], .wales, true, 1),
  (authority23, [201, 112, 0, 225, 134, 223, 45, 76, 203], .england, true, 1),
  (authority23, [201, 112, 0, 225, 134, 223, 45, 76, 203], .wales, true, 1),
  (authority24, [201, 112, 0, 225, 134, 223, 45, 87], .england, true, 1),
  (authority24, [201, 112, 0, 225, 134, 223, 45, 87], .wales, true, 1),
  (authority25, [201, 112, 0, 225, 134, 223, 45, 87], .england, true, 1),
  (authority25, [201, 112, 0, 225, 134, 223, 45, 87], .wales, true, 1),
  (authority26, [201, 112, 0, 225, 134, 223, 45, 107], .england, true, 1),
  (authority26, [201, 112, 0, 225, 134, 223, 45, 107], .wales, true, 1),
  (authority27, [201, 112, 0, 225, 134, 223, 45, 107], .england, true, 1),
  (authority27, [201, 112, 0, 225, 134, 223, 45, 107], .wales, true, 1),
  (authority28, [201, 112, 0, 225, 134, 223, 45, 108], .england, true, 1),
  (authority28, [201, 112, 0, 225, 134, 223, 45, 108], .wales, true, 1),
  (authority29, [201, 112, 0, 225, 134, 223, 45, 108], .england, true, 1),
  (authority29, [201, 112, 0, 225, 134, 223, 45, 108], .wales, true, 1),
  (authority30, [201, 112, 0, 225, 134, 223, 45, 114], .england, true, 1),
  (authority30, [201, 112, 0, 225, 134, 223, 45, 114], .wales, true, 1),
  (authority31, [201, 112, 0, 225, 134, 223, 45, 114], .england, true, 1),
  (authority31, [201, 112, 0, 225, 134, 223, 45, 114], .wales, true, 1),
  (authority32, [201, 112, 0, 225, 134, 223, 45, 115], .england, true, 1),
  (authority32, [201, 112, 0, 225, 134, 223, 45, 115], .wales, true, 1),
  (authority33, [201, 112, 0, 225, 134, 223, 45, 115], .england, true, 1),
  (authority33, [201, 112, 0, 225, 134, 223, 45, 115], .wales, true, 1),
  (authority34, [201, 112, 0, 225, 134, 223, 45, 116], .england, true, 1),
  (authority34, [201, 112, 0, 225, 134, 223, 45, 116], .wales, true, 1),
  (authority35, [201, 112, 0, 225, 134, 223, 45, 116], .england, true, 1),
  (authority35, [201, 112, 0, 225, 134, 223, 45, 116], .wales, true, 1),
  (authority36, [201, 112, 0, 225, 134, 223, 45, 118], .england, true, 1),
  (authority36, [201, 112, 0, 225, 134, 223, 45, 118], .wales, true, 1),
  (authority37, [201, 112, 0, 225, 134, 223, 45, 118], .england, true, 1),
  (authority37, [201, 112, 0, 225, 134, 223, 45, 118], .wales, true, 1),
  (authority38, [201, 112, 0, 225, 134, 223, 45, 134], .england, true, 1),
  (authority38, [201, 112, 0, 225, 134, 223, 45, 134], .wales, true, 1),
  (authority39, [201, 112, 0, 225, 134, 223, 45, 134], .england, true, 1),
  (authority39, [201, 112, 0, 225, 134, 223, 45, 134], .wales, true, 1),
  (authority40, [201, 112, 0, 225, 134, 223, 45, 156], .england, true, 1),
  (authority40, [201, 112, 0, 225, 134, 223, 45, 156], .wales, true, 1),
  (authority41, [201, 112, 0, 225, 134, 223, 45, 156], .england, true, 1),
  (authority41, [201, 112, 0, 225, 134, 223, 45, 156], .wales, true, 1),
  (authority42, [201, 112, 0, 225, 134, 223, 45, 167], .england, true, 1),
  (authority42, [201, 112, 0, 225, 134, 223, 45, 167], .wales, true, 1),
  (authority42, [201, 112, 0, 225, 134, 223, 45, 167, 200], .england, true, 1),
  (authority42, [201, 112, 0, 225, 134, 223, 45, 167, 200], .wales, true, 1),
  (authority42, [201, 112, 0, 225, 134, 223, 45, 167, 203], .england, true, 1),
  (authority42, [201, 112, 0, 225, 134, 223, 45, 167, 203], .wales, true, 1),
  (authority43, [201, 112, 0, 225, 134, 223, 45, 167], .england, true, 1),
  (authority43, [201, 112, 0, 225, 134, 223, 45, 167], .wales, true, 1),
  (authority43, [201, 112, 0, 225, 134, 223, 45, 167, 200], .england, true, 1),
  (authority43, [201, 112, 0, 225, 134, 223, 45, 167, 200], .wales, true, 1),
  (authority43, [201, 112, 0, 225, 134, 223, 45, 167, 203], .england, true, 1),
  (authority43, [201, 112, 0, 225, 134, 223, 45, 167, 203], .wales, true, 1),
  (authority44, [201, 112, 0, 225, 134, 223, 45, 178], .england, true, 1),
  (authority44, [201, 112, 0, 225, 134, 223, 45, 178], .wales, true, 1),
  (authority45, [201, 112, 0, 225, 134, 223, 45, 178], .england, true, 1),
  (authority45, [201, 112, 0, 225, 134, 223, 45, 178], .wales, true, 1),
  (authority46, [201, 112, 0, 225, 134, 223, 45, 189], .england, true, 1),
  (authority46, [201, 112, 0, 225, 134, 223, 45, 189], .wales, true, 1),
  (authority47, [201, 112, 0, 225, 134, 223, 45, 189], .england, true, 1),
  (authority47, [201, 112, 0, 225, 134, 223, 45, 189], .wales, true, 1),
  (authority48, [201, 112, 0, 225, 134, 223, 56, 0], .england, true, 1),
  (authority48, [201, 112, 0, 225, 134, 223, 56, 0], .wales, true, 1),
  (authority48, [201, 112, 0, 225, 134, 223, 56, 123], .england, true, 1),
  (authority48, [201, 112, 0, 225, 134, 223, 56, 123], .wales, true, 1),
  (authority48, [201, 112, 0, 225, 134, 223, 56, 145], .england, true, 1),
  (authority48, [201, 112, 0, 225, 134, 223, 56, 145], .wales, true, 1),
  (authority49, [201, 112, 0, 225, 134, 223, 56, 0], .england, true, 1),
  (authority49, [201, 112, 0, 225, 134, 223, 56, 0], .wales, true, 1),
  (authority49, [201, 112, 0, 225, 134, 223, 56, 123], .england, true, 1),
  (authority49, [201, 112, 0, 225, 134, 223, 56, 123], .wales, true, 1),
  (authority49, [201, 112, 0, 225, 134, 223, 56, 145], .england, true, 1),
  (authority49, [201, 112, 0, 225, 134, 223, 56, 145], .wales, true, 1),
  (authority50, [201, 112, 0, 225, 134, 223, 56, 156], .england, true, 1),
  (authority50, [201, 112, 0, 225, 134, 223, 56, 156], .wales, true, 1),
  (authority51, [201, 112, 0, 225, 134, 223, 56, 156], .england, true, 1),
  (authority51, [201, 112, 0, 225, 134, 223, 56, 156], .wales, true, 1),
  (authority52, [201, 112, 0, 225, 134, 223, 66, 0], .england, true, 1),
  (authority52, [201, 112, 0, 225, 134, 223, 66, 0], .wales, true, 1),
  (authority53, [201, 112, 0, 225, 134, 223, 66, 0], .england, true, 1),
  (authority53, [201, 112, 0, 225, 134, 223, 66, 0], .wales, true, 1),
  (authority54, [201, 112, 0, 225, 134, 223, 66, 123], .england, true, 1),
  (authority54, [201, 112, 0, 225, 134, 223, 66, 123], .wales, true, 1),
  (authority55, [201, 112, 0, 225, 134, 223, 66, 123], .england, true, 1),
  (authority55, [201, 112, 0, 225, 134, 223, 66, 123], .wales, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76], .england, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76], .wales, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76, 0], .england, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76, 0], .wales, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76, 107], .england, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76, 107], .wales, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76, 123], .england, true, 1),
  (authority56, [201, 112, 0, 225, 134, 223, 76, 123], .wales, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76], .england, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76], .wales, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76, 0], .england, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76, 0], .wales, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76, 107], .england, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76, 107], .wales, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76, 123], .england, true, 1),
  (authority57, [201, 112, 0, 225, 134, 223, 76, 123], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 0], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 0], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1, 200], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1, 200], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1, 203], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1, 203], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1, 204], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 1, 204], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 12], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 12], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 12, 200], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 12, 200], .wales, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 12, 203], .england, true, 1),
  (authority58, [201, 112, 0, 225, 134, 223, 87, 12, 203], .wales, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 256 := by decide +kernel
