import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[190, 81, 126, 217, 125], [190, 81, 126, 217, 122], [190, 81, 126, 217, 123], [190, 81, 126, 217, 124], [190, 81, 126, 217, 127], [190, 81, 126, 217, 129]], [], none, .whole⟩
private def authority1 : IndexedScope := ⟨[[190, 81, 138, 217, 1]], [], none, .whole⟩
private def authority2 : IndexedScope := ⟨[[190, 81, 138, 217, 1]], [], none, .whole⟩
private def authority3 : IndexedScope := ⟨[[190, 81, 138, 217, 43]], [], none, .whole⟩
private def authority4 : IndexedScope := ⟨[[190, 81, 138, 217, 43]], [], none, .whole⟩
private def authority5 : IndexedScope := ⟨[[190, 81, 138, 217, 56]], [], none, .whole⟩
private def authority6 : IndexedScope := ⟨[[190, 81, 138, 217, 56]], [], none, .whole⟩
private def authority7 : IndexedScope := ⟨[[190, 81, 138, 217, 60]], [], none, .whole⟩
private def authority8 : IndexedScope := ⟨[[190, 81, 138, 217, 60]], [], none, .whole⟩
private def authority9 : IndexedScope := ⟨[[190, 81, 138, 217, 63]], [], none, .whole⟩
private def authority10 : IndexedScope := ⟨[[190, 81, 138, 217, 63]], [], none, .whole⟩
private def authority11 : IndexedScope := ⟨[[190, 81, 138, 217, 76]], [], none, .whole⟩
private def authority12 : IndexedScope := ⟨[[190, 81, 138, 217, 76]], [], none, .whole⟩
private def authority13 : IndexedScope := ⟨[[190, 81, 138, 217, 89]], [], none, .whole⟩
private def authority14 : IndexedScope := ⟨[[190, 81, 138, 217, 89]], [], none, .whole⟩
private def authority15 : IndexedScope := ⟨[[190, 81, 138, 217, 94]], [], none, .whole⟩
private def authority16 : IndexedScope := ⟨[[190, 81, 138, 217, 94]], [], none, .whole⟩
private def authority17 : IndexedScope := ⟨[[190, 81, 138, 217, 95]], [], none, .whole⟩
private def authority18 : IndexedScope := ⟨[[190, 81, 138, 217, 95]], [], none, .whole⟩
private def authority19 : IndexedScope := ⟨[[190, 81, 138, 217, 110]], [], none, .whole⟩
private def authority20 : IndexedScope := ⟨[[190, 81, 138, 217, 110]], [], none, .whole⟩
private def authority21 : IndexedScope := ⟨[[190, 81, 138, 217, 112]], [], none, .whole⟩
private def authority22 : IndexedScope := ⟨[[190, 81, 138, 217, 112]], [], none, .whole⟩
private def authority23 : IndexedScope := ⟨[[190, 81, 138, 217, 113]], [], none, .whole⟩
private def authority24 : IndexedScope := ⟨[[190, 81, 138, 217, 113]], [], none, .whole⟩
private def authority25 : IndexedScope := ⟨[[190, 81, 138, 217, 114]], [], none, .whole⟩
private def authority26 : IndexedScope := ⟨[[190, 81, 138, 217, 114]], [], none, .whole⟩
private def authority27 : IndexedScope := ⟨[[190, 81, 138, 217, 115]], [], none, .whole⟩
private def authority28 : IndexedScope := ⟨[[190, 81, 138, 217, 115]], [], none, .whole⟩
private def authority29 : IndexedScope := ⟨[[190, 81, 138, 217, 116]], [], none, .whole⟩
private def authority30 : IndexedScope := ⟨[[190, 81, 138, 217, 116]], [], none, .whole⟩
private def authority31 : IndexedScope := ⟨[[190, 81, 138, 217, 117]], [], none, .whole⟩
private def authority32 : IndexedScope := ⟨[[190, 81, 138, 217, 117]], [], none, .whole⟩
private def authority33 : IndexedScope := ⟨[[190, 81, 138, 212, 149], [190, 81, 138, 217, 122], [190, 81, 138, 217, 123], [190, 81, 138, 217, 124], [190, 81, 138, 217, 125], [190, 81, 138, 217, 127]], [], none, .whole⟩
private def authority34 : IndexedScope := ⟨[[190, 81, 149, 217, 1]], [], none, .whole⟩
private def authority35 : IndexedScope := ⟨[[190, 81, 149, 217, 1]], [], none, .whole⟩
private def authority36 : IndexedScope := ⟨[[190, 81, 149, 217, 12]], [], none, .whole⟩
private def authority37 : IndexedScope := ⟨[[190, 81, 149, 217, 12]], [], none, .whole⟩
private def authority38 : IndexedScope := ⟨[[190, 81, 149, 217, 23]], [], none, .whole⟩
private def authority39 : IndexedScope := ⟨[[190, 81, 149, 217, 23]], [], none, .whole⟩
private def authority40 : IndexedScope := ⟨[[190, 81, 149, 217, 32]], [], none, .whole⟩
private def authority41 : IndexedScope := ⟨[[190, 81, 149, 217, 32]], [], none, .whole⟩
private def authority42 : IndexedScope := ⟨[[190, 81, 149, 217, 89]], [], none, .whole⟩
private def authority43 : IndexedScope := ⟨[[190, 81, 149, 217, 89]], [], none, .whole⟩
private def authority44 : IndexedScope := ⟨[[190, 81, 149, 217, 94]], [], none, .whole⟩
private def authority45 : IndexedScope := ⟨[[190, 81, 149, 217, 94]], [], none, .whole⟩
private def authority46 : IndexedScope := ⟨[[190, 81, 149, 217, 95]], [], none, .whole⟩
private def authority47 : IndexedScope := ⟨[[190, 81, 149, 217, 95]], [], none, .whole⟩
private def authority48 : IndexedScope := ⟨[[190, 81, 149, 217, 100]], [], none, .whole⟩
private def authority49 : IndexedScope := ⟨[[190, 81, 149, 217, 100]], [], none, .whole⟩
private def authority50 : IndexedScope := ⟨[[190, 81, 149, 217, 106]], [], none, .whole⟩
private def authority51 : IndexedScope := ⟨[[190, 81, 149, 217, 106]], [], none, .whole⟩
private def authority52 : IndexedScope := ⟨[[190, 81, 149, 217, 113]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [190, 81, 126, 217, 124], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 125], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 125, 0], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 125, 76], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 127], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 127, 0], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 127, 76], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 127, 76, 188], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 127, 76, 191], .scotland, true, 1),
  (authority0, [190, 81, 126, 217, 129], .scotland, true, 1),
  (authority1, [190, 81, 138, 217, 1], .scotland, true, 1),
  (authority1, [190, 81, 138, 217, 1, 0], .scotland, true, 1),
  (authority1, [190, 81, 138, 217, 1, 76], .scotland, true, 1),
  (authority1, [190, 81, 138, 217, 1, 115], .scotland, true, 1),
  (authority2, [190, 81, 138, 217, 1], .scotland, true, 1),
  (authority2, [190, 81, 138, 217, 1, 0], .scotland, true, 1),
  (authority2, [190, 81, 138, 217, 1, 76], .scotland, true, 1),
  (authority2, [190, 81, 138, 217, 1, 115], .scotland, true, 1),
  (authority3, [190, 81, 138, 217, 43], .scotland, true, 1),
  (authority3, [190, 81, 138, 217, 43, 0], .scotland, true, 1),
  (authority3, [190, 81, 138, 217, 43, 76], .scotland, true, 1),
  (authority3, [190, 81, 138, 217, 43, 115], .scotland, true, 1),
  (authority4, [190, 81, 138, 217, 43], .scotland, true, 1),
  (authority4, [190, 81, 138, 217, 43, 0], .scotland, true, 1),
  (authority4, [190, 81, 138, 217, 43, 76], .scotland, true, 1),
  (authority4, [190, 81, 138, 217, 43, 115], .scotland, true, 1),
  (authority5, [190, 81, 138, 217, 56], .scotland, true, 1),
  (authority5, [190, 81, 138, 217, 56, 0], .scotland, true, 1),
  (authority5, [190, 81, 138, 217, 56, 76], .scotland, true, 1),
  (authority6, [190, 81, 138, 217, 56], .scotland, true, 1),
  (authority6, [190, 81, 138, 217, 56, 0], .scotland, true, 1),
  (authority6, [190, 81, 138, 217, 56, 76], .scotland, true, 1),
  (authority7, [190, 81, 138, 217, 60], .scotland, true, 1),
  (authority7, [190, 81, 138, 217, 60, 0], .scotland, true, 1),
  (authority7, [190, 81, 138, 217, 60, 76], .scotland, true, 1),
  (authority8, [190, 81, 138, 217, 60], .scotland, true, 1),
  (authority8, [190, 81, 138, 217, 60, 0], .scotland, true, 1),
  (authority8, [190, 81, 138, 217, 60, 76], .scotland, true, 1),
  (authority9, [190, 81, 138, 217, 63], .scotland, true, 1),
  (authority9, [190, 81, 138, 217, 63, 0], .scotland, true, 1),
  (authority9, [190, 81, 138, 217, 63, 76], .scotland, true, 1),
  (authority10, [190, 81, 138, 217, 63], .scotland, true, 1),
  (authority10, [190, 81, 138, 217, 63, 0], .scotland, true, 1),
  (authority10, [190, 81, 138, 217, 63, 76], .scotland, true, 1),
  (authority11, [190, 81, 138, 217, 76], .scotland, true, 1),
  (authority11, [190, 81, 138, 217, 76, 0], .scotland, true, 1),
  (authority11, [190, 81, 138, 217, 76, 76], .scotland, true, 1),
  (authority12, [190, 81, 138, 217, 76], .scotland, true, 1),
  (authority12, [190, 81, 138, 217, 76, 0], .scotland, true, 1),
  (authority12, [190, 81, 138, 217, 76, 76], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 0], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 76], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 76, 188], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 76, 191], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 76, 192], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 76, 194], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 76, 195], .scotland, true, 1),
  (authority13, [190, 81, 138, 217, 89, 76, 196], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 0], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 76], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 76, 188], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 76, 191], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 76, 192], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 76, 194], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 76, 195], .scotland, true, 1),
  (authority14, [190, 81, 138, 217, 89, 76, 196], .scotland, true, 1),
  (authority15, [190, 81, 138, 217, 94], .scotland, true, 1),
  (authority15, [190, 81, 138, 217, 94, 0], .scotland, true, 1),
  (authority15, [190, 81, 138, 217, 94, 76], .scotland, true, 1),
  (authority15, [190, 81, 138, 217, 94, 76, 188], .scotland, true, 1),
  (authority15, [190, 81, 138, 217, 94, 76, 191], .scotland, true, 1),
  (authority16, [190, 81, 138, 217, 94], .scotland, true, 1),
  (authority16, [190, 81, 138, 217, 94, 0], .scotland, true, 1),
  (authority16, [190, 81, 138, 217, 94, 76], .scotland, true, 1),
  (authority16, [190, 81, 138, 217, 94, 76, 188], .scotland, true, 1),
  (authority16, [190, 81, 138, 217, 94, 76, 191], .scotland, true, 1),
  (authority17, [190, 81, 138, 217, 95], .scotland, true, 1),
  (authority17, [190, 81, 138, 217, 95, 0], .scotland, true, 1),
  (authority17, [190, 81, 138, 217, 95, 76], .scotland, true, 1),
  (authority17, [190, 81, 138, 217, 95, 76, 188], .scotland, true, 1),
  (authority17, [190, 81, 138, 217, 95, 76, 191], .scotland, true, 1),
  (authority17, [190, 81, 138, 217, 95, 76, 192], .scotland, true, 1),
  (authority18, [190, 81, 138, 217, 95], .scotland, true, 1),
  (authority18, [190, 81, 138, 217, 95, 0], .scotland, true, 1),
  (authority18, [190, 81, 138, 217, 95, 76], .scotland, true, 1),
  (authority18, [190, 81, 138, 217, 95, 76, 188], .scotland, true, 1),
  (authority18, [190, 81, 138, 217, 95, 76, 191], .scotland, true, 1),
  (authority18, [190, 81, 138, 217, 95, 76, 192], .scotland, true, 1),
  (authority19, [190, 81, 138, 217, 110], .scotland, true, 1),
  (authority19, [190, 81, 138, 217, 110, 0], .scotland, true, 1),
  (authority19, [190, 81, 138, 217, 110, 76], .scotland, true, 1),
  (authority19, [190, 81, 138, 217, 110, 76, 188], .scotland, true, 1),
  (authority19, [190, 81, 138, 217, 110, 76, 191], .scotland, true, 1),
  (authority19, [190, 81, 138, 217, 110, 76, 192], .scotland, true, 1),
  (authority20, [190, 81, 138, 217, 110], .scotland, true, 1),
  (authority20, [190, 81, 138, 217, 110, 0], .scotland, true, 1),
  (authority20, [190, 81, 138, 217, 110, 76], .scotland, true, 1),
  (authority20, [190, 81, 138, 217, 110, 76, 188], .scotland, true, 1),
  (authority20, [190, 81, 138, 217, 110, 76, 191], .scotland, true, 1),
  (authority20, [190, 81, 138, 217, 110, 76, 192], .scotland, true, 1),
  (authority21, [190, 81, 138, 217, 112], .scotland, true, 1),
  (authority21, [190, 81, 138, 217, 112, 0], .scotland, true, 1),
  (authority21, [190, 81, 138, 217, 112, 76], .scotland, true, 1),
  (authority22, [190, 81, 138, 217, 112], .scotland, true, 1),
  (authority22, [190, 81, 138, 217, 112, 0], .scotland, true, 1),
  (authority22, [190, 81, 138, 217, 112, 76], .scotland, true, 1),
  (authority23, [190, 81, 138, 217, 113], .scotland, true, 1),
  (authority23, [190, 81, 138, 217, 113, 0], .scotland, true, 1),
  (authority23, [190, 81, 138, 217, 113, 76], .scotland, true, 1),
  (authority24, [190, 81, 138, 217, 113], .scotland, true, 1),
  (authority24, [190, 81, 138, 217, 113, 0], .scotland, true, 1),
  (authority24, [190, 81, 138, 217, 113, 76], .scotland, true, 1),
  (authority25, [190, 81, 138, 217, 114], .scotland, true, 1),
  (authority25, [190, 81, 138, 217, 114, 0], .scotland, true, 1),
  (authority25, [190, 81, 138, 217, 114, 76], .scotland, true, 1),
  (authority25, [190, 81, 138, 217, 114, 76, 188], .scotland, true, 1),
  (authority25, [190, 81, 138, 217, 114, 76, 191], .scotland, true, 1),
  (authority25, [190, 81, 138, 217, 114, 76, 192], .scotland, true, 1),
  (authority25, [190, 81, 138, 217, 114, 76, 194], .scotland, true, 1),
  (authority26, [190, 81, 138, 217, 114], .scotland, true, 1),
  (authority26, [190, 81, 138, 217, 114, 0], .scotland, true, 1),
  (authority26, [190, 81, 138, 217, 114, 76], .scotland, true, 1),
  (authority26, [190, 81, 138, 217, 114, 76, 188], .scotland, true, 1),
  (authority26, [190, 81, 138, 217, 114, 76, 191], .scotland, true, 1),
  (authority26, [190, 81, 138, 217, 114, 76, 192], .scotland, true, 1),
  (authority26, [190, 81, 138, 217, 114, 76, 194], .scotland, true, 1),
  (authority27, [190, 81, 138, 217, 115], .scotland, true, 1),
  (authority27, [190, 81, 138, 217, 115, 0], .scotland, true, 1),
  (authority27, [190, 81, 138, 217, 115, 76], .scotland, true, 1),
  (authority28, [190, 81, 138, 217, 115], .scotland, true, 1),
  (authority28, [190, 81, 138, 217, 115, 0], .scotland, true, 1),
  (authority28, [190, 81, 138, 217, 115, 76], .scotland, true, 1),
  (authority29, [190, 81, 138, 217, 116], .scotland, true, 1),
  (authority29, [190, 81, 138, 217, 116, 0], .scotland, true, 1),
  (authority29, [190, 81, 138, 217, 116, 76], .scotland, true, 1),
  (authority30, [190, 81, 138, 217, 116], .scotland, true, 1),
  (authority30, [190, 81, 138, 217, 116, 0], .scotland, true, 1),
  (authority30, [190, 81, 138, 217, 116, 76], .scotland, true, 1),
  (authority31, [190, 81, 138, 217, 117], .scotland, true, 1),
  (authority31, [190, 81, 138, 217, 117, 0], .scotland, true, 1),
  (authority31, [190, 81, 138, 217, 117, 76], .scotland, true, 1),
  (authority31, [190, 81, 138, 217, 117, 115], .scotland, true, 1),
  (authority32, [190, 81, 138, 217, 117], .scotland, true, 1),
  (authority32, [190, 81, 138, 217, 117, 0], .scotland, true, 1),
  (authority32, [190, 81, 138, 217, 117, 76], .scotland, true, 1),
  (authority32, [190, 81, 138, 217, 117, 115], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 122], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123, 0], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123, 76], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123, 76, 188], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123, 76, 191], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123, 115], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123, 115, 188], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 123, 115, 191], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 124], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 124, 0], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 124, 76], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 125], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 125, 0], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 125, 76], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 125, 115], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 125, 115, 188], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 125, 115, 191], .scotland, true, 1),
  (authority33, [190, 81, 138, 217, 127], .scotland, true, 1),
  (authority34, [190, 81, 149, 217, 1], .scotland, true, 1),
  (authority34, [190, 81, 149, 217, 1, 0], .scotland, true, 1),
  (authority34, [190, 81, 149, 217, 1, 76], .scotland, true, 1),
  (authority35, [190, 81, 149, 217, 1], .scotland, true, 1),
  (authority35, [190, 81, 149, 217, 1, 0], .scotland, true, 1),
  (authority35, [190, 81, 149, 217, 1, 76], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 0], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 76], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 115], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 126], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 126, 188], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 126, 191], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 126, 192], .scotland, true, 1),
  (authority36, [190, 81, 149, 217, 12, 138], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 0], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 76], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 115], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 126], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 126, 188], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 126, 191], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 126, 192], .scotland, true, 1),
  (authority37, [190, 81, 149, 217, 12, 138], .scotland, true, 1),
  (authority38, [190, 81, 149, 217, 23], .scotland, true, 1),
  (authority38, [190, 81, 149, 217, 23, 0], .scotland, true, 1),
  (authority38, [190, 81, 149, 217, 23, 76], .scotland, true, 1),
  (authority39, [190, 81, 149, 217, 23], .scotland, true, 1),
  (authority39, [190, 81, 149, 217, 23, 0], .scotland, true, 1),
  (authority39, [190, 81, 149, 217, 23, 76], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32, 0], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32, 76], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32, 115], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32, 115, 188], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32, 115, 191], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32, 115, 192], .scotland, true, 1),
  (authority40, [190, 81, 149, 217, 32, 115, 194], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32, 0], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32, 76], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32, 115], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32, 115, 188], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32, 115, 191], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32, 115, 192], .scotland, true, 1),
  (authority41, [190, 81, 149, 217, 32, 115, 194], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89, 0], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89, 76], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89, 76, 188], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89, 76, 188, 199], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89, 76, 188, 200], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89, 76, 191], .scotland, true, 1),
  (authority42, [190, 81, 149, 217, 89, 115], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89, 0], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89, 76], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89, 76, 188], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89, 76, 188, 199], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89, 76, 188, 200], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89, 76, 191], .scotland, true, 1),
  (authority43, [190, 81, 149, 217, 89, 115], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 0], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 76], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 115], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 126], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 126, 188], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 126, 191], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 126, 192], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 138], .scotland, true, 1),
  (authority44, [190, 81, 149, 217, 94, 149], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 0], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 76], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 115], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 126], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 126, 188], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 126, 191], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 126, 192], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 138], .scotland, true, 1),
  (authority45, [190, 81, 149, 217, 94, 149], .scotland, true, 1),
  (authority46, [190, 81, 149, 217, 95], .scotland, true, 1),
  (authority47, [190, 81, 149, 217, 95], .scotland, true, 1),
  (authority48, [190, 81, 149, 217, 100], .scotland, true, 1),
  (authority49, [190, 81, 149, 217, 100], .scotland, true, 1),
  (authority50, [190, 81, 149, 217, 106], .scotland, true, 1),
  (authority51, [190, 81, 149, 217, 106], .scotland, true, 1),
  (authority52, [190, 81, 149, 217, 113], .scotland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 256 := by decide +kernel
