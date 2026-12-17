import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- uksro-1946-1988--uksro_19461988_en b224d9f19fcfec3a72bffa8a994100cf9618b72e4a2470a01541ca38b5cc7674
example : validPrintEvidence 80 4 [
  ⟨1, 1708, none, .embeddedLayer⟩,
  ⟨2, 2433, none, .embeddedLayer⟩,
  ⟨3, 2343, none, .embeddedLayer⟩,
  ⟨4, 1742, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-1563--uksro_19461563_en d28b9c7f082c313b60b661e3ef90ee1aad17c2af69c172399082081bd86d98b5
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1974), .ocrDraft⟩,
  ⟨2, 0, (some 1806), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1562--uksro_19461562_en 3f20ec0c711909c834b8e9f46c250c83ca56e5be640aa3e12d7a9e5091be2570
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1750), .ocrDraft⟩,
  ⟨2, 0, (some 1587), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1538--uksro_19461538_en 9dc35b4f106ffabcf8b974713d8a9725dc8cd14f21a1114f71b537dde3121bf0
example : validPrintEvidence 80 1 [
  ⟨1, 685, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-1433--uksro_19461433_en 54f89f34829e90048d7738d001ded6e25756035e3a12cee01654b753c0b7c7ef
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1547), .ocrDraft⟩,
  ⟨2, 0, (some 1816), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1387--uksro_19461387_en 5cc35d05fbf5a218210eefc4a85248cf877ebd8731bfb4bd9a3ab60b87a89675
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1910), .ocrDraft⟩,
  ⟨2, 0, (some 1575), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1386--uksro_19461386_en 8c85eb4742086602fb265ee77e67c8c19a5f2dd311096be37114cffd00076ef4
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 2244), .ocrDraft⟩,
  ⟨2, 0, (some 1758), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1086--uksro_19461086_en 968cdbc96d2605538ec6070900f7ca934c44f94a49af6d6ae34e9854a366238f
example : validPrintEvidence 80 4 [
  ⟨1, 963, none, .embeddedLayer⟩,
  ⟨2, 2479, none, .embeddedLayer⟩,
  ⟨3, 2192, none, .embeddedLayer⟩,
  ⟨4, 269, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-1061--uksro_19461061_en 7370e2ad2cdc8dc95be841679c7a05cf4e2c57a73dee842af26c73c720f055a5
example : validPrintEvidence 80 3 [
  ⟨1, 0, (some 1572), .ocrDraft⟩,
  ⟨2, 0, (some 1967), .ocrDraft⟩,
  ⟨3, 0, (some 1780), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1060--uksro_19461060_en 08469247b7eaf790c211eb5c4578d565ddb39e254073fdd5d69b75e6d183eb17
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1529), .ocrDraft⟩,
  ⟨2, 0, (some 1613), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1059--uksro_19461059_en 7d34d17a3dc8ff88b939b9f50b4613c7d25b1c9014ba7438b4c0fe4d75b7302e
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1748), .ocrDraft⟩,
  ⟨2, 0, (some 2032), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1044--uksro_19461044_en da20044a204358c9e53f863c4b13334a9452b082fbcb01401c6bb74416704de9
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1674), .ocrDraft⟩,
  ⟨2, 0, (some 1845), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1043--uksro_19461043_en da7d993b5852cf268264e4850bc8bf2e7f1f80ee6cacdf4564a4d30ca639354e
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 2023), .ocrDraft⟩,
  ⟨2, 0, (some 1678), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1042--uksro_19461042_en 07d1d4c86f3b3ca1e61a1c0d246537b1e9c0ed5a1ea8087ece0cf82e2c2bc515
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1752), .ocrDraft⟩,
  ⟨2, 0, (some 2077), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1040--uksro_19461040_en e9a950f66e0402f318c9f883a2429ce371d55591331d3cbd50413a016a33a0dc
example : validPrintEvidence 80 1 [
  ⟨1, 0, (some 2169), .ocrDraft⟩
] = true := by decide

-- uksro-1946-1039--uksro_19461039_en 499fc20865bb0a6005d0bb9ab398c6cd9e43144fa64df3ccd04a1d67dd856120
example : validPrintEvidence 80 3 [
  ⟨1, 0, (some 2004), .ocrDraft⟩,
  ⟨2, 0, (some 2381), .ocrDraft⟩,
  ⟨3, 0, (some 1987), .ocrDraft⟩
] = true := by decide

-- uksro-1946-817--uksro_19460817_en 28fb96abd636b74f14510de8c3d0676ea187e69e797fdb2e91f22a9a3067e25a
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1796), .ocrDraft⟩,
  ⟨2, 0, (some 1683), .ocrDraft⟩
] = true := by decide

-- uksro-1946-816--uksro_19460816_en c7f76027586d1cf620e9d69b42214d25927d08065d8319909f27f80a35bfdc3b
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1941), .ocrDraft⟩,
  ⟨2, 0, (some 1694), .ocrDraft⟩
] = true := by decide

-- uksro-1946-594--uksro_19460594_en 5e66688e7bfd3781bec0fd6da9179c4a02b79722b0ee760c3f5c67827f053b54
example : validPrintEvidence 80 2 [
  ⟨1, 567, none, .embeddedLayer⟩,
  ⟨2, 1914, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-593--uksro_19460593_en 5e247e1517fa78de13f73ab850d1ba9ac028579c5cd4f418bead8549cc7d1ec8
example : validPrintEvidence 80 2 [
  ⟨1, 998, none, .embeddedLayer⟩,
  ⟨2, 1407, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-592--uksro_19460592_en d8630cf34b83905835edac09badcaaaf7b6112450be8edda348ae50dd49e3032
example : validPrintEvidence 80 2 [
  ⟨1, 531, none, .embeddedLayer⟩,
  ⟨2, 1938, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-591--uksro_19460591_en 25de41852003dd2530b5da4bfacae85de4bd03b4a297ce7e335b4e5128188d64
example : validPrintEvidence 80 2 [
  ⟨1, 646, none, .embeddedLayer⟩,
  ⟨2, 1538, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-441--uksro_19460441_en 30e7f56fa90adc9f439f0cd9a08ecf8b92f712f35f2810a699cf14bc57318b5c
example : validPrintEvidence 80 3 [
  ⟨1, 0, (some 1914), .ocrDraft⟩,
  ⟨2, 0, (some 1673), .ocrDraft⟩,
  ⟨3, 0, (some 2026), .ocrDraft⟩
] = true := by decide

-- uksro-1946-320--uksro_19460320_en 92014bccdefe0f4a0a6b34e856e35f84150ff889e4d89e68b7d50d58a43e3527
example : validPrintEvidence 80 3 [
  ⟨1, 1114, none, .embeddedLayer⟩,
  ⟨2, 1306, none, .embeddedLayer⟩,
  ⟨3, 264, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-293--uksro_19460293_en 952818fd411621d956264cbfd185635722fa58b117c2a2e1ff276a9a5dedf9d5
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1505), .ocrDraft⟩,
  ⟨2, 0, (some 1869), .ocrDraft⟩
] = true := by decide

-- uksro-1946-156--uksro_19460156_en 18f4c00233e66ce5c9b4b02beef724ba47472805eda538795411055c57f1e051
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1748), .ocrDraft⟩,
  ⟨2, 0, (some 1755), .ocrDraft⟩
] = true := by decide

-- uksro-1946-155--uksro_19460155_en 481b0dc87f065c8c2831269f678fb47b1d8350f5de56d1e03d8ebbfcd92170d7
example : validPrintEvidence 80 8 [
  ⟨1, 1100, none, .embeddedLayer⟩,
  ⟨2, 1903, none, .embeddedLayer⟩,
  ⟨3, 2410, none, .embeddedLayer⟩,
  ⟨4, 2138, none, .embeddedLayer⟩,
  ⟨5, 2468, none, .embeddedLayer⟩,
  ⟨6, 2453, none, .embeddedLayer⟩,
  ⟨7, 2079, none, .embeddedLayer⟩,
  ⟨8, 1017, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-11--uksro_19460011_en c1716215e27ccf86f0a11982e3cd56457b7b206dea2ab661ad635e21cd2e23ee
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1943), .ocrDraft⟩,
  ⟨2, 0, (some 1496), .ocrDraft⟩
] = true := by decide

-- nisro-1945-139--nisro_19450139_en 4f8110f5d088f5f9bf5589bffd1d66b1a76cd412889525366d438d71108b525f
example : validPrintEvidence 80 5 [
  ⟨1, 1595, none, .embeddedLayer⟩,
  ⟨2, 2239, none, .embeddedLayer⟩,
  ⟨3, 2216, none, .embeddedLayer⟩,
  ⟨4, 1760, none, .embeddedLayer⟩,
  ⟨5, 2034, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-138--nisro_19450138_en a97992ac3f27b1d0b9f536243b41b396b107423dcdd2d727190606f53747bd6c
example : validPrintEvidence 80 2 [
  ⟨1, 1582, none, .embeddedLayer⟩,
  ⟨2, 1462, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-137--nisro_19450137_en f94e66fde74030da9c1616415ddb9a72985eb37f471ddd813d2c8bc0a16cbb7e
example : validPrintEvidence 80 2 [
  ⟨1, 1101, none, .embeddedLayer⟩,
  ⟨2, 2035, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-136--nisro_19450136_en 4d36f32a616b78f253d9cd15cbfbffc1f4494d590360391596afb204f128392b
example : validPrintEvidence 80 2 [
  ⟨1, 1438, none, .embeddedLayer⟩,
  ⟨2, 1414, none, .embeddedLayer⟩
] = true := by decide
