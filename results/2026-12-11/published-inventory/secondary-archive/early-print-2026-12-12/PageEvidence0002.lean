import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1947-172--nisro_19470172_en 32452f5d9b4e691b08e336430293a90b3ce8746305d51cb5e3125316e39973e9
example : validPrintEvidence 80 5 [
  ⟨1, 1837, none, .embeddedLayer⟩,
  ⟨2, 2356, none, .embeddedLayer⟩,
  ⟨3, 2156, none, .embeddedLayer⟩,
  ⟨4, 2398, none, .embeddedLayer⟩,
  ⟨5, 1784, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-170--nisro_19470170_en 59fb2ed7ff4884fa32953b81f9f9b614ab2b0b255823cb25929d98bef1082fde
example : validPrintEvidence 80 5 [
  ⟨1, 1538, none, .embeddedLayer⟩,
  ⟨2, 2319, none, .embeddedLayer⟩,
  ⟨3, 2065, none, .embeddedLayer⟩,
  ⟨4, 1827, none, .embeddedLayer⟩,
  ⟨5, 2852, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-169--nisro_19470169_en fc7bba1deee7925b9f7fb42210199224317375fca82d018239ce0293475d5a21
example : validPrintEvidence 80 3 [
  ⟨1, 1611, none, .embeddedLayer⟩,
  ⟨2, 2130, none, .embeddedLayer⟩,
  ⟨3, 1610, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-168--nisro_19470168_en a942cf1bddd3d18592769c5a9261b47e30a121b2c79b2f2cf01ce7f44238fda9
example : validPrintEvidence 80 2 [
  ⟨1, 1565, none, .embeddedLayer⟩,
  ⟨2, 1528, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-167--nisro_19470167_en 3d8cfb6f75d868a642938d3acc7fc3b5fc1f14191fee85dfee4b62bd039348eb
example : validPrintEvidence 80 24 [
  ⟨1, 1738, none, .embeddedLayer⟩,
  ⟨2, 2203, none, .embeddedLayer⟩,
  ⟨3, 2129, none, .embeddedLayer⟩,
  ⟨4, 2387, none, .embeddedLayer⟩,
  ⟨5, 2495, none, .embeddedLayer⟩,
  ⟨6, 2354, none, .embeddedLayer⟩,
  ⟨7, 2219, none, .embeddedLayer⟩,
  ⟨8, 2236, none, .embeddedLayer⟩,
  ⟨9, 1977, none, .embeddedLayer⟩,
  ⟨10, 2059, none, .embeddedLayer⟩,
  ⟨11, 2016, none, .embeddedLayer⟩,
  ⟨12, 2131, none, .embeddedLayer⟩,
  ⟨13, 2055, none, .embeddedLayer⟩,
  ⟨14, 1960, none, .embeddedLayer⟩,
  ⟨15, 1900, none, .embeddedLayer⟩,
  ⟨16, 1939, none, .embeddedLayer⟩,
  ⟨17, 1970, none, .embeddedLayer⟩,
  ⟨18, 1806, none, .embeddedLayer⟩,
  ⟨19, 1934, none, .embeddedLayer⟩,
  ⟨20, 2184, none, .embeddedLayer⟩,
  ⟨21, 2066, none, .embeddedLayer⟩,
  ⟨22, 1852, none, .embeddedLayer⟩,
  ⟨23, 1732, none, .embeddedLayer⟩,
  ⟨24, 2328, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-166--nisro_19470166_en 24eaa4db9885e38cc492cf93f0f94131d6d347a11efc649a0cd4aea3ed5d6865
example : validPrintEvidence 80 2 [
  ⟨1, 1534, none, .embeddedLayer⟩,
  ⟨2, 1596, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-165--nisro_19470165_en bae5cc6b5e4b8dba95679548e9ad07fd481061fc7d94090288cfde040f543b1b
example : validPrintEvidence 80 2 [
  ⟨1, 1649, none, .embeddedLayer⟩,
  ⟨2, 1491, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-163--nisro_19470163_en 600020e8b2d723f752c94a432e58d8f7b240e7691577ad5cdfb6ef4fdbdb3347
example : validPrintEvidence 80 2 [
  ⟨1, 1700, none, .embeddedLayer⟩,
  ⟨2, 1485, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-162--nisro_19470162_en f71d7005f290b9a4ba6218b0595e6602656af966608f6512f96f9520610f0b7f
example : validPrintEvidence 80 2 [
  ⟨1, 1364, none, .embeddedLayer⟩,
  ⟨2, 1529, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-161--nisro_19470161_en 10128e10aded78caf707d036b93c5844d0d95960b2d871dc6dbb8ccdae891845
example : validPrintEvidence 80 12 [
  ⟨1, 2273, none, .embeddedLayer⟩,
  ⟨2, 2058, none, .embeddedLayer⟩,
  ⟨3, 2253, none, .embeddedLayer⟩,
  ⟨4, 2634, none, .embeddedLayer⟩,
  ⟨5, 2521, none, .embeddedLayer⟩,
  ⟨6, 1418, none, .embeddedLayer⟩,
  ⟨7, 1100, none, .embeddedLayer⟩,
  ⟨8, 1594, none, .embeddedLayer⟩,
  ⟨9, 1640, none, .embeddedLayer⟩,
  ⟨10, 1699, none, .embeddedLayer⟩,
  ⟨11, 2517, none, .embeddedLayer⟩,
  ⟨12, 2675, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-160--nisro_19470160_en 750c8335fe15d55063ce6298534c62da880f1ec6f02ab3e4060fa24e1377ef07
example : validPrintEvidence 80 2 [
  ⟨1, 807, none, .embeddedLayer⟩,
  ⟨2, 1696, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-159--nisro_19470159_en 9b753c971921b195d81dee3cd2d34162a84accea315f1285e10a507596826500
example : validPrintEvidence 80 3 [
  ⟨1, 1600, none, .embeddedLayer⟩,
  ⟨2, 1947, none, .embeddedLayer⟩,
  ⟨3, 2472, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-158--nisro_19470158_en 1024a28e7a97368aafdcfdb24a4e7c289b22bfe048d75fc745bc6351afbe2dde
example : validPrintEvidence 80 12 [
  ⟨1, 1154, none, .embeddedLayer⟩,
  ⟨2, 1944, none, .embeddedLayer⟩,
  ⟨3, 1718, none, .embeddedLayer⟩,
  ⟨4, 1169, none, .embeddedLayer⟩,
  ⟨5, 1677, none, .embeddedLayer⟩,
  ⟨6, 1914, none, .embeddedLayer⟩,
  ⟨7, 2257, none, .embeddedLayer⟩,
  ⟨8, 1916, none, .embeddedLayer⟩,
  ⟨9, 1784, none, .embeddedLayer⟩,
  ⟨10, 1555, none, .embeddedLayer⟩,
  ⟨11, 1035, none, .embeddedLayer⟩,
  ⟨12, 1251, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-157--nisro_19470157_en 7998d9c96829899095904abaa948194f8cc85a84d1ccae4245174b90426f878d
example : validPrintEvidence 80 3 [
  ⟨1, 1610, none, .embeddedLayer⟩,
  ⟨2, 1886, none, .embeddedLayer⟩,
  ⟨3, 1892, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-155--nisro_19470155_en 2229fd618d6ce4027253e6ff4a5a47293c21d3065a2abe5767adb0c681e6579c
example : validPrintEvidence 80 11 [
  ⟨1, 2359, none, .embeddedLayer⟩,
  ⟨2, 2043, none, .embeddedLayer⟩,
  ⟨3, 1600, none, .embeddedLayer⟩,
  ⟨4, 1514, none, .embeddedLayer⟩,
  ⟨5, 2597, none, .embeddedLayer⟩,
  ⟨6, 1535, none, .embeddedLayer⟩,
  ⟨7, 1704, none, .embeddedLayer⟩,
  ⟨8, 2635, none, .embeddedLayer⟩,
  ⟨9, 2369, none, .embeddedLayer⟩,
  ⟨10, 2729, none, .embeddedLayer⟩,
  ⟨11, 2004, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-154--nisro_19470154_en a44f6913d4964ea49d395deac22b93ce9f50ef57f3f612637c1e7ae4786967c4
example : validPrintEvidence 80 3 [
  ⟨1, 1783, none, .embeddedLayer⟩,
  ⟨2, 1820, none, .embeddedLayer⟩,
  ⟨3, 1549, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-153--nisro_19470153_en 49bb67ef844a2a94a9f82f17c4604f50082b92b3228fd55235bb116fc5b61970
example : validPrintEvidence 80 4 [
  ⟨1, 1755, none, .embeddedLayer⟩,
  ⟨2, 1724, none, .embeddedLayer⟩,
  ⟨3, 1871, none, .embeddedLayer⟩,
  ⟨4, 1649, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-152--nisro_19470152_en aa2c63956967c8942cda2fca3b573db702abf92b46ef045c7a018f32c9278aca
example : validPrintEvidence 80 2 [
  ⟨1, 1485, none, .embeddedLayer⟩,
  ⟨2, 1697, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-151--nisro_19470151_en 226563548fdb178f73c30c4657e3e84791b1c7b71f1f4f2f67ddf811b390d656
example : validPrintEvidence 80 2 [
  ⟨1, 1534, none, .embeddedLayer⟩,
  ⟨2, 1737, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-150--nisro_19470150_en 6a9d15f60c77410451fd55fb0168b4374e5342fe8d119e909904322eb9e34da2
example : validPrintEvidence 80 4 [
  ⟨1, 1833, none, .embeddedLayer⟩,
  ⟨2, 2034, none, .embeddedLayer⟩,
  ⟨3, 2011, none, .embeddedLayer⟩,
  ⟨4, 1623, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-149--nisro_19470149_en f5c9f6ff7588d4b81e036a331b2c3341c0d05f2f13189fc9dabbb7cda174f796
example : validPrintEvidence 80 1 [
  ⟨1, 1610, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-148--nisro_19470148_en c1abd8e2559e62cf157f71499950909dc2de46c556d14defd991f8ebc5033ffe
example : validPrintEvidence 80 5 [
  ⟨1, 1953, none, .embeddedLayer⟩,
  ⟨2, 1264, none, .embeddedLayer⟩,
  ⟨3, 1980, none, .embeddedLayer⟩,
  ⟨4, 2941, none, .embeddedLayer⟩,
  ⟨5, 2226, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-147--nisro_19470147_en ce0ca3b63c4a4222c165daac4560408912da19abe847feaaa993c7ac4896348d
example : validPrintEvidence 80 2 [
  ⟨1, 1743, none, .embeddedLayer⟩,
  ⟨2, 1735, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-146--nisro_19470146_en 8ce9088206da51d88670ccc8ab7b225ba832c82ebb2dea4a42c143c4996497f9
example : validPrintEvidence 80 2 [
  ⟨1, 1849, none, .embeddedLayer⟩,
  ⟨2, 1602, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-144--nisro_19470144_en 4d61b5a8667e8795c993dd2362c0ee11c3c668c86af975f35fbd61696f72e246
example : validPrintEvidence 80 1 [
  ⟨1, 1666, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-143--nisro_19470143_en b76d655874a2fdc2d9d242f291737c6116ae54f88b5291a3575d3dbc640a3670
example : validPrintEvidence 80 1 [
  ⟨1, 1647, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-142--nisro_19470142_en fcebe71eccb542104a787184d6578213cfc71e9eb8d427d81e3985e6022fb20b
example : validPrintEvidence 80 5 [
  ⟨1, 1547, none, .embeddedLayer⟩,
  ⟨2, 1879, none, .embeddedLayer⟩,
  ⟨3, 1200, none, .embeddedLayer⟩,
  ⟨4, 966, none, .embeddedLayer⟩,
  ⟨5, 1225, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-141--nisro_19470141_en 0883df520496838a743999c6d88bccbc5351527da6e1d84c4926e911c276ae20
example : validPrintEvidence 80 5 [
  ⟨1, 1149, none, .embeddedLayer⟩,
  ⟨2, 2069, none, .embeddedLayer⟩,
  ⟨3, 2140, none, .embeddedLayer⟩,
  ⟨4, 2133, none, .embeddedLayer⟩,
  ⟨5, 1381, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-140--nisro_19470140_en 6a1254eff929c2583185e5b4693889af0be06037ade15bda0246c43c8b149e48
example : validPrintEvidence 80 2 [
  ⟨1, 1804, none, .embeddedLayer⟩,
  ⟨2, 1931, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-139--nisro_19470139_en 993de7912c215c6c7dc49fe7e15d6ceb3c6854847a1e51ad9f1dfd28d24a5e8f
example : validPrintEvidence 80 3 [
  ⟨1, 2018, none, .embeddedLayer⟩,
  ⟨2, 2058, none, .embeddedLayer⟩,
  ⟨3, 1502, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-138--nisro_19470138_en e5bdc49c5e19fd95e6c1706877c93e792c2f8d61a143a9b0b3bfe6cfbeb3de5b
example : validPrintEvidence 80 1 [
  ⟨1, 1608, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-137--nisro_19470137_en 8c1d813df00fd4fa9a1d1898c965d3ea82479164f22da246dde5fc66387b2c76
example : validPrintEvidence 80 4 [
  ⟨1, 1700, none, .embeddedLayer⟩,
  ⟨2, 1898, none, .embeddedLayer⟩,
  ⟨3, 1926, none, .embeddedLayer⟩,
  ⟨4, 1423, none, .embeddedLayer⟩
] = true := by decide
