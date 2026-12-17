import UKLaw.Legislation.CourtsRepetition2013
open UKLaw.Legislation.CourtsRepetition2013

example : may = ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : october = ⟨2013, 10, 7, by decide +kernel⟩ := by decide +kernel
example : (List.range 191).filter earlier = [1, 2, 3, 4, 5, 13] := by decide +kernel
example : (List.range 191).filter later = [6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190] := by decide +kernel
example : (List.range 191).filter laterDistinct = [6, 7, 8, 9, 10, 12, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190] := by decide +kernel
example : initial 11 = none := by decide +kernel
example : initial 12 = some october := by decide +kernel
example : initial 13 = some may := by decide +kernel
example : initial 14 = some october := by decide +kernel
example : reserved .northernIreland 2 true = true := by decide +kernel
example : reserved .northernIreland 3 true = true := by decide +kernel
example : reserved .northernIreland 3 false = false := by decide +kernel
example : paragraph13 .england false = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : paragraph13 .england true = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : paragraph13 .wales false = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : paragraph13 .wales true = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : paragraph13 .scotland false = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : paragraph13 .scotland true = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : paragraph13 .northernIreland false = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
example : paragraph13 .northernIreland true = some ⟨2013, 5, 8, by decide +kernel⟩ := by decide +kernel
