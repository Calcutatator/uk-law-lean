import UKLaw.Legislation.FinanceFollowup2023
open Std.Time UKLaw.Legislation.FinanceFollowup2023 UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace UKLaw.CheckedFinance2023
def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
example : start .alcoholChapter = .wholeStarted ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2023, 7, 11, by decide +kernel⟩] [] = start .alcoholChapter := by decide +kernel
example : start .defaultDay = .wholeStarted ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2023, 7, 11, by decide +kernel⟩] [] = start .defaultDay := by decide +kernel
example : start .earlierInstruction = .fullyStartedBy ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 7, 11, by decide +kernel⟩] = start .earlierInstruction := by decide +kernel
example : start .firstRemainder = .fullyStartedBy ⟨2023, 8, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 8, 1, by decide +kernel⟩] = start .firstRemainder := by decide +kernel
example : start .hgv = .fullyStartedBy ⟨2023, 8, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 8, 1, by decide +kernel⟩] = start .hgv := by decide +kernel
example : start .later2024 = .fullyStartedBy ⟨2024, 2, 22, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 2, 22, by decide +kernel⟩] = start .later2024 := by decide +kernel
example : start .later2025 = .fullyStartedBy ⟨2025, 3, 20, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 3, 20, by decide +kernel⟩] = start .later2025 := by decide +kernel
example : start .later2026 = .fullyStartedBy ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2026, 3, 18, by decide +kernel⟩] = start .later2026 := by decide +kernel
example : start .safeguards = .fullyStartedBy ⟨2024, 5, 13, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 5, 13, by decide +kernel⟩] = start .safeguards := by decide +kernel
example : start .secondRemainder = .fullyStartedBy ⟨2025, 2, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 2, 1, by decide +kernel⟩] = start .secondRemainder := by decide +kernel
example : start .trade = .fullyStartedBy ⟨2023, 8, 25, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 8, 25, by decide +kernel⟩] = start .trade := by decide +kernel
example : start .vatInterest = .wholeStarted ⟨2023, 3, 15, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2023, 3, 15, by decide +kernel⟩] [] = start .vatInterest := by decide +kernel
private def g0 : List (Subject × Rule × Bool × Nat) := [
  (.added2024, .later2024, false, 2180),
  (.added2025, .later2025, false, 1776),
  (.added2026, .later2026, false, 724),
  (.scheduleNo 1 0, .defaultDay, false, 324),
  (.scheduleNo 10 0, .firstRemainder, false, 300),
  (.scheduleNo 11 0, .firstRemainder, false, 28),
  (.scheduleNo 12 0, .firstRemainder, false, 52),
  (.scheduleNo 12 0, .firstRemainder, true, 480),
  (.scheduleNo 13 0, .secondRemainder, false, 4),
  (.scheduleNo 13 1, .firstRemainder, false, 4),
  (.scheduleNo 13 10, .firstRemainder, false, 4),
  (.scheduleNo 13 11, .firstRemainder, false, 16),
  (.scheduleNo 13 12, .firstRemainder, false, 4),
  (.scheduleNo 13 13, .firstRemainder, false, 4),
  (.scheduleNo 13 14, .firstRemainder, false, 12),
  (.scheduleNo 13 15, .firstRemainder, false, 16),
  (.scheduleNo 13 16, .firstRemainder, false, 12),
  (.scheduleNo 13 17, .firstRemainder, false, 4),
  (.scheduleNo 13 18, .firstRemainder, false, 16),
  (.scheduleNo 13 19, .firstRemainder, false, 16),
  (.scheduleNo 13 2, .firstRemainder, false, 20),
  (.scheduleNo 13 20, .firstRemainder, false, 4),
  (.scheduleNo 13 21, .secondRemainder, false, 4),
  (.scheduleNo 13 22, .secondRemainder, false, 32),
  (.scheduleNo 13 23, .secondRemainder, false, 16),
  (.scheduleNo 13 24, .secondRemainder, false, 4),
  (.scheduleNo 13 25, .secondRemainder, false, 4),
  (.scheduleNo 13 26, .secondRemainder, false, 16),
  (.scheduleNo 13 27, .secondRemainder, false, 4),
  (.scheduleNo 13 28, .secondRemainder, false, 4),
  (.scheduleNo 13 29, .secondRemainder, false, 16),
  (.scheduleNo 13 3, .firstRemainder, false, 4),
  (.scheduleNo 13 30, .secondRemainder, false, 24),
  (.scheduleNo 13 31, .secondRemainder, false, 4),
  (.scheduleNo 13 32, .secondRemainder, false, 12),
  (.scheduleNo 13 33, .secondRemainder, false, 12),
  (.scheduleNo 13 4, .firstRemainder, false, 24),
  (.scheduleNo 13 5, .firstRemainder, false, 4),
  (.scheduleNo 13 6, .firstRemainder, false, 4),
  (.scheduleNo 13 7, .firstRemainder, false, 4)
]
example : g0.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g0.map (fun (_, _, _, n) => n)).sum = 6192 := by decide +kernel
example : (g0.map (fun (_, _, h, n) => if h then n else 0)).sum = 480 := by decide +kernel
example : (g0.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 324 := by decide +kernel
example : (g0.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 5868 := by decide +kernel
private def g40 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 13 8, .firstRemainder, false, 4),
  (.scheduleNo 13 9, .firstRemainder, false, 4),
  (.scheduleNo 14 0, .defaultDay, false, 2832),
  (.scheduleNo 14 0, .defaultDay, true, 8),
  (.scheduleNo 15 0, .defaultDay, false, 156),
  (.scheduleNo 16 0, .defaultDay, false, 452),
  (.scheduleNo 16 0, .defaultDay, true, 40),
  (.scheduleNo 17 0, .defaultDay, false, 4),
  (.scheduleNo 18 0, .defaultDay, false, 128),
  (.scheduleNo 19 0, .trade, false, 776),
  (.scheduleNo 2 0, .defaultDay, false, 436),
  (.scheduleNo 20 0, .safeguards, false, 64),
  (.scheduleNo 21 0, .earlierInstruction, false, 128),
  (.scheduleNo 22 0, .hgv, false, 184),
  (.scheduleNo 23 0, .defaultDay, false, 304),
  (.scheduleNo 24 0, .defaultDay, false, 116),
  (.scheduleNo 3 0, .defaultDay, false, 568),
  (.scheduleNo 4 0, .earlierInstruction, false, 4),
  (.scheduleNo 4 1, .defaultDay, false, 96),
  (.scheduleNo 4 10, .defaultDay, false, 4),
  (.scheduleNo 4 11, .earlierInstruction, false, 32),
  (.scheduleNo 4 12, .defaultDay, false, 72),
  (.scheduleNo 4 13, .defaultDay, false, 16),
  (.scheduleNo 4 14, .earlierInstruction, false, 12),
  (.scheduleNo 4 15, .defaultDay, false, 16),
  (.scheduleNo 4 2, .defaultDay, false, 4),
  (.scheduleNo 4 3, .defaultDay, false, 80),
  (.scheduleNo 4 4, .defaultDay, false, 44),
  (.scheduleNo 4 5, .defaultDay, false, 36),
  (.scheduleNo 4 6, .defaultDay, false, 16),
  (.scheduleNo 4 7, .defaultDay, false, 4),
  (.scheduleNo 4 8, .earlierInstruction, false, 20),
  (.scheduleNo 4 9, .earlierInstruction, false, 24),
  (.scheduleNo 5 0, .defaultDay, false, 112),
  (.scheduleNo 6 0, .firstRemainder, false, 256),
  (.scheduleNo 7 0, .firstRemainder, false, 4),
  (.scheduleNo 8 0, .firstRemainder, false, 4),
  (.scheduleNo 9 0, .firstRemainder, false, 4),
  (.sectionNo 1 0, .defaultDay, false, 4),
  (.sectionNo 10 0, .defaultDay, false, 20)
]
example : g40.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g40.map (fun (_, _, _, n) => n)).sum = 7088 := by decide +kernel
example : (g40.map (fun (_, _, h, n) => if h then n else 0)).sum = 48 := by decide +kernel
example : (g40.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 5568 := by decide +kernel
example : (g40.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 1520 := by decide +kernel
private def g80 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 100 0, .firstRemainder, false, 44),
  (.sectionNo 101 0, .firstRemainder, false, 20),
  (.sectionNo 102 0, .firstRemainder, false, 84),
  (.sectionNo 103 0, .firstRemainder, false, 32),
  (.sectionNo 104 0, .firstRemainder, false, 104),
  (.sectionNo 105 0, .firstRemainder, false, 4),
  (.sectionNo 106 0, .firstRemainder, false, 44),
  (.sectionNo 107 0, .firstRemainder, false, 4),
  (.sectionNo 108 0, .firstRemainder, false, 4),
  (.sectionNo 109 0, .firstRemainder, false, 12),
  (.sectionNo 11 0, .defaultDay, false, 20),
  (.sectionNo 110 0, .secondRemainder, false, 16),
  (.sectionNo 111 0, .secondRemainder, false, 12),
  (.sectionNo 112 0, .firstRemainder, false, 4),
  (.sectionNo 113 0, .firstRemainder, false, 20),
  (.sectionNo 114 0, .firstRemainder, false, 4),
  (.sectionNo 115 0, .firstRemainder, false, 12),
  (.sectionNo 116 0, .firstRemainder, false, 12),
  (.sectionNo 117 0, .alcoholChapter, false, 16),
  (.sectionNo 118 0, .alcoholChapter, false, 40),
  (.sectionNo 119 0, .alcoholChapter, false, 68),
  (.sectionNo 12 0, .defaultDay, false, 40),
  (.sectionNo 120 0, .alcoholChapter, false, 44),
  (.sectionNo 121 0, .defaultDay, false, 44),
  (.sectionNo 122 0, .defaultDay, false, 80),
  (.sectionNo 122 0, .defaultDay, true, 16),
  (.sectionNo 123 0, .defaultDay, false, 4),
  (.sectionNo 124 0, .defaultDay, false, 64),
  (.sectionNo 125 0, .defaultDay, false, 20),
  (.sectionNo 126 0, .defaultDay, false, 36),
  (.sectionNo 127 0, .defaultDay, false, 164),
  (.sectionNo 128 0, .defaultDay, false, 68),
  (.sectionNo 129 0, .defaultDay, false, 24),
  (.sectionNo 13 0, .defaultDay, false, 4),
  (.sectionNo 130 0, .defaultDay, false, 40),
  (.sectionNo 131 0, .defaultDay, false, 12),
  (.sectionNo 132 0, .defaultDay, false, 44),
  (.sectionNo 133 0, .defaultDay, false, 40),
  (.sectionNo 134 0, .defaultDay, false, 68),
  (.sectionNo 135 0, .defaultDay, false, 48)
]
example : g80.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g80.map (fun (_, _, _, n) => n)).sum = 1436 := by decide +kernel
example : (g80.map (fun (_, _, h, n) => if h then n else 0)).sum = 16 := by decide +kernel
example : (g80.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1004 := by decide +kernel
example : (g80.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 432 := by decide +kernel
private def g120 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 136 0, .defaultDay, false, 4),
  (.sectionNo 137 0, .defaultDay, false, 4),
  (.sectionNo 138 0, .defaultDay, false, 36),
  (.sectionNo 139 0, .defaultDay, false, 20),
  (.sectionNo 14 0, .defaultDay, false, 52),
  (.sectionNo 140 0, .defaultDay, false, 16),
  (.sectionNo 141 0, .defaultDay, false, 104),
  (.sectionNo 142 0, .defaultDay, false, 60),
  (.sectionNo 143 0, .defaultDay, false, 28),
  (.sectionNo 144 0, .defaultDay, false, 52),
  (.sectionNo 145 0, .defaultDay, false, 36),
  (.sectionNo 146 0, .defaultDay, false, 12),
  (.sectionNo 147 0, .defaultDay, false, 4),
  (.sectionNo 148 0, .defaultDay, false, 28),
  (.sectionNo 148 0, .defaultDay, true, 8),
  (.sectionNo 149 0, .defaultDay, false, 88),
  (.sectionNo 15 0, .defaultDay, false, 72),
  (.sectionNo 150 0, .defaultDay, false, 76),
  (.sectionNo 151 0, .defaultDay, false, 104),
  (.sectionNo 152 0, .defaultDay, false, 20),
  (.sectionNo 153 0, .defaultDay, false, 12),
  (.sectionNo 154 0, .defaultDay, false, 32),
  (.sectionNo 155 0, .defaultDay, false, 16),
  (.sectionNo 156 0, .defaultDay, false, 28),
  (.sectionNo 157 0, .defaultDay, false, 60),
  (.sectionNo 158 0, .defaultDay, false, 128),
  (.sectionNo 159 0, .defaultDay, false, 16),
  (.sectionNo 16 0, .defaultDay, false, 80),
  (.sectionNo 160 0, .defaultDay, false, 40),
  (.sectionNo 161 0, .defaultDay, false, 56),
  (.sectionNo 162 0, .defaultDay, false, 56),
  (.sectionNo 163 0, .defaultDay, false, 52),
  (.sectionNo 164 0, .defaultDay, false, 32),
  (.sectionNo 165 0, .defaultDay, false, 36),
  (.sectionNo 166 0, .defaultDay, false, 56),
  (.sectionNo 167 0, .defaultDay, false, 28),
  (.sectionNo 168 0, .defaultDay, false, 80),
  (.sectionNo 168 0, .defaultDay, true, 40),
  (.sectionNo 169 0, .defaultDay, false, 40),
  (.sectionNo 17 0, .defaultDay, false, 80)
]
example : g120.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g120.map (fun (_, _, _, n) => n)).sum = 1792 := by decide +kernel
example : (g120.map (fun (_, _, h, n) => if h then n else 0)).sum = 48 := by decide +kernel
example : (g120.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1792 := by decide +kernel
example : (g120.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g160 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 170 0, .defaultDay, false, 112),
  (.sectionNo 171 0, .defaultDay, false, 124),
  (.sectionNo 172 0, .defaultDay, false, 80),
  (.sectionNo 173 0, .defaultDay, false, 48),
  (.sectionNo 174 0, .defaultDay, false, 32),
  (.sectionNo 175 0, .defaultDay, false, 36),
  (.sectionNo 176 0, .defaultDay, false, 68),
  (.sectionNo 177 0, .defaultDay, false, 20),
  (.sectionNo 178 0, .defaultDay, false, 60),
  (.sectionNo 179 0, .defaultDay, false, 28),
  (.sectionNo 18 0, .defaultDay, false, 4),
  (.sectionNo 18 0, .defaultDay, true, 8),
  (.sectionNo 180 0, .defaultDay, false, 112),
  (.sectionNo 180 0, .defaultDay, true, 12),
  (.sectionNo 181 0, .defaultDay, false, 12),
  (.sectionNo 182 0, .defaultDay, false, 56),
  (.sectionNo 183 0, .defaultDay, false, 52),
  (.sectionNo 184 0, .defaultDay, false, 72),
  (.sectionNo 185 0, .defaultDay, false, 88),
  (.sectionNo 186 0, .defaultDay, false, 44),
  (.sectionNo 187 0, .defaultDay, false, 72),
  (.sectionNo 188 0, .defaultDay, false, 20),
  (.sectionNo 189 0, .defaultDay, false, 32),
  (.sectionNo 19 0, .defaultDay, false, 4),
  (.sectionNo 19 0, .defaultDay, true, 68),
  (.sectionNo 190 0, .defaultDay, false, 56),
  (.sectionNo 191 0, .defaultDay, false, 36),
  (.sectionNo 192 0, .defaultDay, false, 124),
  (.sectionNo 193 0, .defaultDay, false, 4),
  (.sectionNo 194 0, .defaultDay, false, 64),
  (.sectionNo 195 0, .defaultDay, false, 36),
  (.sectionNo 196 0, .defaultDay, false, 88),
  (.sectionNo 197 0, .defaultDay, false, 112),
  (.sectionNo 198 0, .defaultDay, false, 16),
  (.sectionNo 199 0, .defaultDay, false, 56),
  (.sectionNo 2 0, .defaultDay, false, 16),
  (.sectionNo 20 0, .defaultDay, false, 16),
  (.sectionNo 200 0, .defaultDay, false, 12),
  (.sectionNo 201 0, .defaultDay, false, 36),
  (.sectionNo 202 0, .defaultDay, false, 32)
]
example : g160.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g160.map (fun (_, _, _, n) => n)).sum = 1968 := by decide +kernel
example : (g160.map (fun (_, _, h, n) => if h then n else 0)).sum = 88 := by decide +kernel
example : (g160.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1968 := by decide +kernel
example : (g160.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g200 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 203 0, .defaultDay, false, 76),
  (.sectionNo 204 0, .defaultDay, false, 20),
  (.sectionNo 205 0, .defaultDay, false, 28),
  (.sectionNo 206 0, .defaultDay, false, 108),
  (.sectionNo 207 0, .defaultDay, false, 20),
  (.sectionNo 208 0, .defaultDay, false, 68),
  (.sectionNo 209 0, .defaultDay, false, 32),
  (.sectionNo 21 0, .defaultDay, false, 32),
  (.sectionNo 210 0, .defaultDay, false, 20),
  (.sectionNo 211 0, .defaultDay, false, 48),
  (.sectionNo 212 0, .defaultDay, false, 100),
  (.sectionNo 213 0, .defaultDay, false, 116),
  (.sectionNo 214 0, .defaultDay, false, 72),
  (.sectionNo 215 0, .defaultDay, false, 60),
  (.sectionNo 216 0, .defaultDay, false, 68),
  (.sectionNo 217 0, .defaultDay, false, 92),
  (.sectionNo 218 0, .defaultDay, false, 68),
  (.sectionNo 219 0, .defaultDay, false, 24),
  (.sectionNo 22 0, .defaultDay, false, 28),
  (.sectionNo 220 0, .defaultDay, false, 16),
  (.sectionNo 221 0, .defaultDay, false, 32),
  (.sectionNo 222 0, .defaultDay, false, 4),
  (.sectionNo 223 0, .defaultDay, false, 72),
  (.sectionNo 224 0, .defaultDay, false, 24),
  (.sectionNo 225 0, .defaultDay, false, 32),
  (.sectionNo 226 0, .defaultDay, false, 60),
  (.sectionNo 227 0, .defaultDay, false, 28),
  (.sectionNo 228 0, .defaultDay, false, 36),
  (.sectionNo 229 0, .defaultDay, false, 60),
  (.sectionNo 23 0, .defaultDay, false, 36),
  (.sectionNo 230 0, .defaultDay, false, 12),
  (.sectionNo 231 0, .defaultDay, false, 44),
  (.sectionNo 232 0, .defaultDay, false, 56),
  (.sectionNo 233 0, .defaultDay, false, 32),
  (.sectionNo 234 0, .defaultDay, false, 112),
  (.sectionNo 235 0, .defaultDay, false, 36),
  (.sectionNo 236 0, .defaultDay, false, 112),
  (.sectionNo 237 0, .defaultDay, false, 32),
  (.sectionNo 238 0, .defaultDay, false, 4),
  (.sectionNo 239 0, .defaultDay, false, 100)
]
example : g200.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g200.map (fun (_, _, _, n) => n)).sum = 2020 := by decide +kernel
example : (g200.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g200.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 2020 := by decide +kernel
example : (g200.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g240 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 24 0, .defaultDay, false, 72),
  (.sectionNo 240 0, .defaultDay, false, 28),
  (.sectionNo 241 0, .defaultDay, false, 24),
  (.sectionNo 242 0, .defaultDay, false, 52),
  (.sectionNo 243 0, .defaultDay, false, 20),
  (.sectionNo 244 0, .defaultDay, false, 44),
  (.sectionNo 245 0, .defaultDay, false, 20),
  (.sectionNo 246 0, .defaultDay, false, 104),
  (.sectionNo 247 0, .defaultDay, false, 20),
  (.sectionNo 248 0, .defaultDay, false, 4),
  (.sectionNo 249 0, .defaultDay, false, 56),
  (.sectionNo 25 0, .defaultDay, false, 4),
  (.sectionNo 250 0, .defaultDay, false, 44),
  (.sectionNo 251 0, .defaultDay, false, 24),
  (.sectionNo 252 0, .defaultDay, false, 24),
  (.sectionNo 253 0, .defaultDay, false, 88),
  (.sectionNo 254 0, .defaultDay, false, 4),
  (.sectionNo 255 0, .defaultDay, false, 32),
  (.sectionNo 256 0, .defaultDay, false, 36),
  (.sectionNo 257 0, .defaultDay, false, 16),
  (.sectionNo 258 0, .defaultDay, false, 4),
  (.sectionNo 259 0, .defaultDay, false, 28),
  (.sectionNo 26 0, .defaultDay, false, 12),
  (.sectionNo 260 0, .defaultDay, false, 4),
  (.sectionNo 261 0, .defaultDay, false, 4),
  (.sectionNo 262 0, .defaultDay, false, 20),
  (.sectionNo 263 0, .defaultDay, false, 48),
  (.sectionNo 264 0, .defaultDay, false, 4),
  (.sectionNo 265 0, .defaultDay, false, 32),
  (.sectionNo 266 0, .defaultDay, false, 108),
  (.sectionNo 267 0, .defaultDay, false, 32),
  (.sectionNo 267 0, .defaultDay, true, 8),
  (.sectionNo 268 0, .defaultDay, false, 4),
  (.sectionNo 269 0, .defaultDay, false, 56),
  (.sectionNo 269 0, .defaultDay, true, 8),
  (.sectionNo 27 0, .defaultDay, false, 60),
  (.sectionNo 270 0, .defaultDay, false, 44),
  (.sectionNo 271 0, .defaultDay, false, 28),
  (.sectionNo 272 0, .defaultDay, false, 108),
  (.sectionNo 273 0, .defaultDay, false, 144)
]
example : g240.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g240.map (fun (_, _, _, n) => n)).sum = 1472 := by decide +kernel
example : (g240.map (fun (_, _, h, n) => if h then n else 0)).sum = 16 := by decide +kernel
example : (g240.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1472 := by decide +kernel
example : (g240.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g280 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 274 0, .defaultDay, false, 4),
  (.sectionNo 275 0, .defaultDay, false, 12),
  (.sectionNo 276 0, .defaultDay, false, 48),
  (.sectionNo 277 0, .defaultDay, false, 4),
  (.sectionNo 278 0, .defaultDay, false, 4),
  (.sectionNo 279 0, .defaultDay, false, 64),
  (.sectionNo 28 0, .defaultDay, false, 52),
  (.sectionNo 280 0, .defaultDay, false, 40),
  (.sectionNo 281 0, .defaultDay, false, 44),
  (.sectionNo 282 0, .defaultDay, false, 68),
  (.sectionNo 283 0, .defaultDay, false, 76),
  (.sectionNo 284 0, .defaultDay, false, 60),
  (.sectionNo 285 0, .defaultDay, false, 68),
  (.sectionNo 286 0, .defaultDay, false, 32),
  (.sectionNo 287 0, .defaultDay, false, 64),
  (.sectionNo 288 0, .defaultDay, false, 88),
  (.sectionNo 289 0, .defaultDay, false, 12),
  (.sectionNo 29 0, .defaultDay, false, 4),
  (.sectionNo 290 0, .defaultDay, false, 84),
  (.sectionNo 291 0, .defaultDay, false, 28),
  (.sectionNo 292 0, .defaultDay, false, 56),
  (.sectionNo 293 0, .defaultDay, false, 68),
  (.sectionNo 294 0, .defaultDay, false, 84),
  (.sectionNo 295 0, .defaultDay, false, 68),
  (.sectionNo 296 0, .defaultDay, false, 100),
  (.sectionNo 297 0, .defaultDay, false, 76),
  (.sectionNo 298 0, .defaultDay, false, 84),
  (.sectionNo 299 0, .defaultDay, false, 60),
  (.sectionNo 3 0, .defaultDay, false, 36),
  (.sectionNo 30 0, .earlierInstruction, false, 4),
  (.sectionNo 30 1, .earlierInstruction, false, 4),
  (.sectionNo 30 2, .defaultDay, false, 4),
  (.sectionNo 30 3, .defaultDay, false, 4),
  (.sectionNo 30 4, .defaultDay, false, 4),
  (.sectionNo 300 0, .defaultDay, false, 136),
  (.sectionNo 301 0, .defaultDay, false, 104),
  (.sectionNo 302 0, .defaultDay, false, 84),
  (.sectionNo 303 0, .defaultDay, false, 56),
  (.sectionNo 304 0, .defaultDay, false, 40),
  (.sectionNo 305 0, .defaultDay, false, 64)
]
example : g280.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g280.map (fun (_, _, _, n) => n)).sum = 1992 := by decide +kernel
example : (g280.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g280.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1984 := by decide +kernel
example : (g280.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 8 := by decide +kernel
private def g320 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 306 0, .defaultDay, false, 72),
  (.sectionNo 307 0, .defaultDay, false, 76),
  (.sectionNo 308 0, .defaultDay, false, 44),
  (.sectionNo 309 0, .defaultDay, false, 52),
  (.sectionNo 31 0, .defaultDay, false, 28),
  (.sectionNo 310 0, .defaultDay, false, 44),
  (.sectionNo 311 0, .defaultDay, false, 32),
  (.sectionNo 312 0, .defaultDay, false, 4),
  (.sectionNo 313 0, .defaultDay, false, 4),
  (.sectionNo 314 0, .defaultDay, false, 12),
  (.sectionNo 315 0, .defaultDay, false, 4),
  (.sectionNo 316 0, .defaultDay, false, 32),
  (.sectionNo 317 0, .defaultDay, false, 16),
  (.sectionNo 318 0, .defaultDay, false, 20),
  (.sectionNo 319 0, .earlierInstruction, false, 4),
  (.sectionNo 319 1, .earlierInstruction, false, 4),
  (.sectionNo 319 2, .earlierInstruction, false, 4),
  (.sectionNo 319 3, .earlierInstruction, false, 12),
  (.sectionNo 319 4, .earlierInstruction, false, 24),
  (.sectionNo 319 5, .defaultDay, false, 4),
  (.sectionNo 319 6, .defaultDay, false, 4),
  (.sectionNo 32 0, .defaultDay, false, 20),
  (.sectionNo 320 0, .earlierInstruction, false, 4),
  (.sectionNo 320 1, .earlierInstruction, false, 4),
  (.sectionNo 320 2, .earlierInstruction, false, 28),
  (.sectionNo 320 3, .defaultDay, false, 4),
  (.sectionNo 321 0, .defaultDay, false, 4),
  (.sectionNo 322 0, .defaultDay, false, 100),
  (.sectionNo 323 0, .defaultDay, false, 24),
  (.sectionNo 324 0, .defaultDay, false, 88),
  (.sectionNo 325 0, .defaultDay, false, 16),
  (.sectionNo 326 0, .defaultDay, false, 24),
  (.sectionNo 327 0, .defaultDay, false, 28),
  (.sectionNo 328 0, .defaultDay, false, 24),
  (.sectionNo 329 0, .defaultDay, false, 12),
  (.sectionNo 33 0, .defaultDay, false, 40),
  (.sectionNo 330 0, .defaultDay, false, 68),
  (.sectionNo 331 0, .defaultDay, false, 24),
  (.sectionNo 332 0, .defaultDay, false, 60),
  (.sectionNo 333 0, .defaultDay, false, 24)
]
example : g320.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g320.map (fun (_, _, _, n) => n)).sum = 1092 := by decide +kernel
example : (g320.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g320.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1008 := by decide +kernel
example : (g320.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 84 := by decide +kernel
private def g360 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 334 0, .vatInterest, false, 24),
  (.sectionNo 335 0, .earlierInstruction, false, 32),
  (.sectionNo 336 0, .earlierInstruction, false, 36),
  (.sectionNo 337 0, .defaultDay, false, 12),
  (.sectionNo 338 0, .defaultDay, false, 20),
  (.sectionNo 339 0, .defaultDay, false, 48),
  (.sectionNo 34 0, .defaultDay, false, 4),
  (.sectionNo 340 0, .defaultDay, false, 76),
  (.sectionNo 341 0, .defaultDay, false, 16),
  (.sectionNo 342 0, .defaultDay, false, 64),
  (.sectionNo 343 0, .defaultDay, false, 44),
  (.sectionNo 344 0, .defaultDay, false, 260),
  (.sectionNo 345 0, .defaultDay, false, 60),
  (.sectionNo 346 0, .defaultDay, false, 28),
  (.sectionNo 347 0, .defaultDay, false, 36),
  (.sectionNo 348 0, .earlierInstruction, false, 4),
  (.sectionNo 348 1, .earlierInstruction, false, 20),
  (.sectionNo 348 2, .earlierInstruction, false, 4),
  (.sectionNo 348 3, .defaultDay, false, 4),
  (.sectionNo 348 4, .defaultDay, false, 4),
  (.sectionNo 349 0, .defaultDay, false, 160),
  (.sectionNo 35 0, .defaultDay, false, 16),
  (.sectionNo 350 0, .defaultDay, false, 4),
  (.sectionNo 351 0, .defaultDay, false, 60),
  (.sectionNo 352 0, .earlierInstruction, false, 88),
  (.sectionNo 353 0, .defaultDay, false, 4),
  (.sectionNo 354 0, .defaultDay, false, 4),
  (.sectionNo 36 0, .earlierInstruction, false, 4),
  (.sectionNo 36 1, .defaultDay, false, 4),
  (.sectionNo 36 2, .defaultDay, false, 4),
  (.sectionNo 36 3, .defaultDay, false, 4),
  (.sectionNo 36 4, .defaultDay, false, 4),
  (.sectionNo 36 5, .earlierInstruction, false, 4),
  (.sectionNo 36 6, .defaultDay, false, 4),
  (.sectionNo 37 0, .defaultDay, false, 4),
  (.sectionNo 38 0, .defaultDay, false, 72),
  (.sectionNo 39 0, .defaultDay, false, 56),
  (.sectionNo 4 0, .defaultDay, false, 12),
  (.sectionNo 40 0, .defaultDay, false, 20),
  (.sectionNo 41 0, .defaultDay, false, 36)
]
example : g360.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g360.map (fun (_, _, _, n) => n)).sum = 1360 := by decide +kernel
example : (g360.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g360.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1168 := by decide +kernel
example : (g360.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 192 := by decide +kernel
private def g400 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 42 0, .defaultDay, false, 28),
  (.sectionNo 43 0, .defaultDay, false, 16),
  (.sectionNo 44 0, .firstRemainder, false, 36),
  (.sectionNo 45 0, .firstRemainder, false, 32),
  (.sectionNo 46 0, .firstRemainder, false, 12),
  (.sectionNo 47 0, .firstRemainder, false, 12),
  (.sectionNo 48 0, .firstRemainder, false, 20),
  (.sectionNo 49 0, .firstRemainder, false, 20),
  (.sectionNo 5 0, .defaultDay, false, 12),
  (.sectionNo 50 0, .firstRemainder, false, 12),
  (.sectionNo 51 0, .firstRemainder, false, 56),
  (.sectionNo 52 0, .firstRemainder, false, 60),
  (.sectionNo 53 0, .firstRemainder, false, 28),
  (.sectionNo 54 0, .firstRemainder, false, 44),
  (.sectionNo 55 0, .firstRemainder, false, 28),
  (.sectionNo 56 0, .firstRemainder, false, 68),
  (.sectionNo 57 0, .firstRemainder, false, 60),
  (.sectionNo 58 0, .firstRemainder, false, 28),
  (.sectionNo 59 0, .firstRemainder, false, 60),
  (.sectionNo 6 0, .defaultDay, false, 16),
  (.sectionNo 60 0, .firstRemainder, false, 60),
  (.sectionNo 61 0, .firstRemainder, false, 56),
  (.sectionNo 62 0, .firstRemainder, false, 20),
  (.sectionNo 63 0, .firstRemainder, false, 24),
  (.sectionNo 64 0, .firstRemainder, false, 72),
  (.sectionNo 65 0, .firstRemainder, false, 24),
  (.sectionNo 66 0, .firstRemainder, false, 24),
  (.sectionNo 67 0, .firstRemainder, false, 28),
  (.sectionNo 68 0, .firstRemainder, false, 40),
  (.sectionNo 69 0, .firstRemainder, false, 64),
  (.sectionNo 7 0, .defaultDay, false, 36),
  (.sectionNo 70 0, .firstRemainder, false, 12),
  (.sectionNo 71 0, .firstRemainder, false, 4),
  (.sectionNo 72 0, .firstRemainder, false, 12),
  (.sectionNo 73 0, .firstRemainder, false, 20),
  (.sectionNo 74 0, .secondRemainder, false, 20),
  (.sectionNo 75 0, .firstRemainder, false, 88),
  (.sectionNo 76 0, .firstRemainder, false, 12),
  (.sectionNo 77 0, .firstRemainder, false, 12),
  (.sectionNo 78 0, .firstRemainder, false, 88)
]
example : g400.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g400.map (fun (_, _, _, n) => n)).sum = 1364 := by decide +kernel
example : (g400.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g400.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 108 := by decide +kernel
example : (g400.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 1256 := by decide +kernel
private def g440 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 79 0, .firstRemainder, false, 24),
  (.sectionNo 8 0, .defaultDay, false, 32),
  (.sectionNo 80 0, .firstRemainder, false, 88),
  (.sectionNo 81 0, .firstRemainder, false, 24),
  (.sectionNo 82 0, .secondRemainder, false, 32),
  (.sectionNo 83 0, .secondRemainder, false, 48),
  (.sectionNo 84 0, .secondRemainder, false, 12),
  (.sectionNo 85 0, .secondRemainder, false, 20),
  (.sectionNo 86 0, .firstRemainder, false, 68),
  (.sectionNo 87 0, .firstRemainder, false, 24),
  (.sectionNo 88 0, .firstRemainder, false, 112),
  (.sectionNo 89 0, .secondRemainder, false, 32),
  (.sectionNo 9 0, .defaultDay, false, 4),
  (.sectionNo 90 0, .firstRemainder, false, 28),
  (.sectionNo 91 0, .firstRemainder, false, 28),
  (.sectionNo 92 0, .firstRemainder, false, 60),
  (.sectionNo 93 0, .firstRemainder, false, 24),
  (.sectionNo 94 0, .firstRemainder, false, 72),
  (.sectionNo 95 0, .firstRemainder, false, 36),
  (.sectionNo 96 0, .firstRemainder, false, 24),
  (.sectionNo 97 0, .firstRemainder, false, 88),
  (.sectionNo 98 0, .firstRemainder, false, 104),
  (.sectionNo 99 0, .firstRemainder, false, 32)
]
example : g440.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))
    = true := by decide +kernel
example : (g440.map (fun (_, _, _, n) => n)).sum = 1016 := by decide +kernel
example : (g440.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g440.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 36 := by decide +kernel
example : (g440.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 980 := by decide +kernel
example : 6192 + 7088 + 1436 + 1792 + 1968 + 2020 + 1472 + 1992 + 1092 + 1360 + 1364 + 1016 = 28792 := by decide +kernel
example : 480 + 48 + 16 + 48 + 88 + 0 + 16 + 0 + 0 + 0 + 0 + 0 = 696 := by decide +kernel
example : 324 + 5568 + 1004 + 1792 + 1968 + 2020 + 1472 + 1984 + 1008 + 1168 + 108 + 36 = 18452 := by decide +kernel
example : 5868 + 1520 + 432 + 0 + 0 + 0 + 0 + 8 + 84 + 192 + 1256 + 980 = 10340 := by decide +kernel

example : rule (.sectionNo 89 1) = .secondRemainder ∧
    rule (.scheduleNo 13 0) = .secondRemainder ∧ rule (.scheduleNo 13 20) = .firstRemainder ∧
    rule (.scheduleNo 13 21) = .secondRemainder := by decide +kernel
example : rule (.sectionNo 319 5) = .defaultDay ∧ rule (.sectionNo 319 4) = .earlierInstruction ∧
    rule (.sectionNo 320 2) = .earlierInstruction := by decide +kernel
example : savedInvestigation .established ⟨2023,8,24,by decide⟩ = .established ∧
    savedInvestigation .established ⟨2023,8,25,by decide⟩ = .ruledOut := by decide +kernel
example : deemedApproval .established .unverified = .unverified ∧
    deemedApproval .established .established = .established := by decide +kernel
example : transition .established .established approvals = .producedAndChargedOnAugustFirst ∧
    transition .established .ruledOut approvals = .chargedAt approvals ∧
    transition .unverified .established alcohol = .unverified := by decide +kernel
example : lastWineDay = ⟨2025,1,31,by decide⟩ ∧ deemedStrength alcohol .established 1150 = some 1250 ∧
    deemedStrength lastWineDay .established 1450 = some 1250 ∧
    deemedStrength lastWineDay .established 1451 = none ∧
    deemedStrength approvals .established 1250 = none := by decide +kernel

open Filing
example : deadline periodBoundary ⟨2024,12,31,by decide⟩ .established .belowThresholdNotification =
    some earliest ∧
    deadline ⟨2025,1,1,by decide⟩ ⟨2025,12,31,by decide⟩ .established (.selfAssessment .established) =
    some ⟨2027,6,30,by decide⟩ ∧
    deadline ⟨2025,1,1,by decide⟩ ⟨2025,12,31,by decide⟩ .established .belowThresholdNotification =
    some ⟨2027,3,31,by decide⟩ := by decide +kernel
example : applyMinimum earliest = earliest ∧
    deadline ⟨2023,12,30,by decide⟩ ⟨2024,11,30,by decide⟩ .established .belowThresholdNotification =
    none ∧ deadline periodBoundary ⟨2024,12,30,by decide⟩ .established (.selfAssessment .unverified) =
    none := by decide +kernel

open Levy
private def annual : Inputs :=
  ⟨⟨⟨2023,1,1,by decide⟩, ⟨2023,12,31,by decide⟩, true⟩, [⟨25000,7500⟩,⟨75000,7500⟩],
    2000000000,150000000,.established⟩
example : benchmarkTotal annual = 750000000 ∧
    assess annual = some ⟨45000000 * (365 * 100 * 365),365 * 100 * 365⟩ := by decide +kernel
example : assess { annual with scopeAndAttribution := .unverified } = none ∧
    assess { annual with allocated := [⟨50000,7500⟩] } = some ⟨0,365 * 100 * 365⟩ ∧
    qualifies { annual with allocated := [⟨50001,7500⟩] } = true := by decide +kernel

private def straddling : Inputs :=
  ⟨⟨⟨2026,6,27,by decide⟩, ⟨2026,7,6,by decide⟩, false⟩, [⟨2000,8200⟩],46000000,1600000,.established⟩
example : straddling.period.before = 4 ∧ straddling.period.after = 6 ∧
    rateWeight straddling.period = 510 ∧ scaledExcess straddling = 220000000 ∧
    assess straddling = some ⟨112200000000,365000⟩ := by decide +kernel
example : rateWeight ⟨change,change,false⟩ = 55 ∧
    adjustment .established 10000 12000 = some 2000 ∧
    adjustment .unverified 10000 12000 = none := by decide +kernel
end UKLaw.CheckedFinance2023
