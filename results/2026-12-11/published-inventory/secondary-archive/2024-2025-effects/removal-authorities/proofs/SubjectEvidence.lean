import UKLaw.Interpretation.RemovalEvidence
import UKLaw.Legislation.SentencingRecall
import UKLaw.Interpretation.Commencement

open Std.Time UKLaw UKLaw.Interpretation
open RemovalAuthority RemovalEvidence EventCommencement
set_option maxHeartbeats 0

-- Reported subject nisr/2024/108
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/115
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/160
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 15, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/180
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 20, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/14" : String) ≠ "article/13" := by decide +kernel

-- Reported subject nisr/2024/189
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.conflictingIdentity, (some (.onDay ⟨2025, 9, 15, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject nisr/2024/20
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 3, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/206
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/5" : String) ≠ "article/7" := by decide +kernel

-- Reported subject nisr/2024/211
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 3, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/216
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 2, 12, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/220
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 20, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/14" : String) ≠ "article/13" := by decide +kernel

-- Reported subject nisr/2024/23
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 30, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/42
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 3, 23, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/63
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 11, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("" : String) ≠ "schedule/3" := by decide +kernel

-- Reported subject nisr/2024/69
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 5, 7, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/71
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 4, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/73
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 5, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/76
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 7, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2024/80
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 1, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : (⟨2024, 12, 11, by decide +kernel⟩ : PlainDate).addDays (21) = ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "139/1" ⟨2025, 1, 1, by decide +kernel⟩ = some ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "1" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "2" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "3" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "7" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "57" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "127" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject nisr/2024/86
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 4, 6, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject nisr/2024/88
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 3, 11, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : (⟨2025, 3, 10, by decide +kernel⟩ : PlainDate).addDays (1) = ⟨2025, 3, 11, by decide +kernel⟩ := by decide +kernel

-- Reported subject nisr/2024/9
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.conflictingIdentity, (some (.onDay ⟨2026, 8, 3, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : ("article/15" : String) ≠ "article/16" := by decide +kernel

-- Reported subject nisr/2025/108
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/5" : String) ≠ "article/7" := by decide +kernel

-- Reported subject nisr/2025/15
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 20, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/14" : String) ≠ "article/13" := by decide +kernel

-- Reported subject nisr/2025/195
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 9, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : (⟨2026, 9, 7, by decide +kernel⟩ : PlainDate).addDays (1) = ⟨2026, 9, 8, by decide +kernel⟩ := by decide +kernel

-- Reported subject nisr/2025/28
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 3, 11, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : (⟨2026, 3, 10, by decide +kernel⟩ : PlainDate).addDays (1) = ⟨2026, 3, 11, by decide +kernel⟩ := by decide +kernel

-- Reported subject nisr/2025/38
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 3, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2025/48
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/5" : String) ≠ "article/7" := by decide +kernel

-- Reported subject nisr/2025/63
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject nisr/2025/64
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 5, 5, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2025/67
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩, ⟨.originalClause, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject nisr/2025/88
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/5" : String) ≠ "article/7" := by decide +kernel

-- Reported subject nisr/2025/89
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 20, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/14" : String) ≠ "article/13" := by decide +kernel

-- Reported subject ssi/2024/100
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2024/186
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject ssi/2024/21
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 7, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2024/22
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 7, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2024/235
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["3"]) "15" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["3"]) "3" ⟨2026, 4, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2024/236
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["2"]) "7/a" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["2"]) "2" ⟨2026, 4, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2024/237
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["2"]) "5" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["2"]) "2" ⟨2026, 4, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2024/238
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["3"]) "10" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["3"]) "3" ⟨2026, 4, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2024/239
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["2"]) "5" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["2"]) "2" ⟨2026, 4, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2024/240
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["2"]) "5" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["2"]) "2" ⟨2026, 4, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2024/278
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2024/41
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 9, 25, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : startFor .all "5/2" ⟨2026, 9, 25, by decide +kernel⟩ = some ⟨2026, 9, 25, by decide +kernel⟩ := by decide +kernel

-- Reported subject ssi/2024/42
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 1, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : (⟨2024, 12, 11, by decide +kernel⟩ : PlainDate).addDays (21) = ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "139/1" ⟨2025, 1, 1, by decide +kernel⟩ = some ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "1" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "2" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "3" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "7" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "57" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "127" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2024/6
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 2, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2024/60
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 4, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : appliesFrom .established ⟨2025, 4, 1, by decide +kernel⟩ (some ⟨2025, 4, 1, by decide +kernel⟩) = .established := by decide +kernel
example : appliesFrom .established ⟨2025, 4, 1, by decide +kernel⟩ (some ((⟨2025, 4, 1, by decide +kernel⟩ : PlainDate).addDays (-1))) = .ruledOut := by decide +kernel
example : appliesFrom .unverified ⟨2025, 4, 1, by decide +kernel⟩ (some ⟨2025, 4, 1, by decide +kernel⟩) = .unverified := by decide +kernel

-- Reported subject ssi/2024/89
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2025, 3, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/105
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/140
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 3, 13, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor .all "3" ⟨2026, 3, 13, by decide +kernel⟩ = some ⟨2026, 3, 13, by decide +kernel⟩ := by decide +kernel
example : ("paragraph/3" : String) ≠ "section/3" := by decide +kernel

-- Reported subject ssi/2025/141
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 3, 13, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor .all "2/2" ⟨2026, 3, 13, by decide +kernel⟩ = some ⟨2026, 3, 13, by decide +kernel⟩ := by decide +kernel
example : ("paragraph/2/2" : String) ≠ "section/2/2" := by decide +kernel

-- Reported subject ssi/2025/18
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/194
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 11, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/224
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 21, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/288
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 11, 17, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/291
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 12, 15, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/30
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/399
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 12, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject ssi/2025/41
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : appliesFrom .established ⟨2026, 4, 1, by decide +kernel⟩ (some ⟨2026, 4, 1, by decide +kernel⟩) = .established := by decide +kernel
example : appliesFrom .established ⟨2026, 4, 1, by decide +kernel⟩ (some ((⟨2026, 4, 1, by decide +kernel⟩ : PlainDate).addDays (-1))) = .ruledOut := by decide +kernel
example : appliesFrom .unverified ⟨2026, 4, 1, by decide +kernel⟩ (some ⟨2026, 4, 1, by decide +kernel⟩) = .unverified := by decide +kernel

-- Reported subject ssi/2025/42
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 3, 30, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["2"]) "3" ⟨2025, 3, 30, by decide +kernel⟩ = some ⟨2025, 3, 30, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["2"]) "2" ⟨2025, 3, 30, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject ssi/2025/9
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["2"]) "7/b" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["2"]) "2" ⟨2026, 4, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject uksi/2024/1003
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 10, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/101
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.only ["5"]) "5" ⟨2025, 4, 1, by decide +kernel⟩ = some ⟨2025, 4, 1, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2024/1037
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1038
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 10, 28, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1070
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 11, 12, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1100
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2034, 11, 5, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2024/1102
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2034, 11, 5, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2024/1103
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2034, 11, 5, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2024/1104
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2034, 11, 5, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2024/1105
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2034, 11, 5, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2024/1110
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2024, 12, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1134
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 11, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1150
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.endsDay ⟨2024, 12, 3, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : activation ⟨2024, 12, 4, by decide +kernel⟩ (some ⟨2024, 12, 3, by decide +kernel⟩) ⟨2026, 12, 11, by decide +kernel⟩ = .revokedBeforeStart := by decide +kernel
example : (⟨2024, 12, 4, by decide +kernel⟩ : PlainDate).addDays (-1) = ⟨2024, 12, 3, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2024/1165
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 11, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1168
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 11, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1170
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 8, 4, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2024/1188
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1190
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 11, 26, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1203
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 23, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1204
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2024/1230
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 13, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1241
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1254
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 23, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1282
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 2, 11, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1305
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 11, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1350
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1354
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 12, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1382
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 2, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1385
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 27, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/1387
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 12, 29, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/154
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 8, 3, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/167
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/171
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 3, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/213
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 4, 6, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2024/220
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 10, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/239
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 3, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.only ["1", "4"]) "4" ⟨2024, 3, 19, by decide +kernel⟩ = some ⟨2024, 3, 19, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2024/242
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 5, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/321
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/3" : String) ≠ "section/3" := by decide +kernel

-- Reported subject uksi/2024/348
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.beginsDay ⟨2025, 3, 20, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : compare (⟨2024, 10, 30, by decide +kernel⟩ : PlainDate) ⟨2025, 3, 20, by decide +kernel⟩ = .lt := by decide +kernel
example : commencement1978 .parliamentAct (some ⟨2025, 3, 20, by decide +kernel⟩) .noProvision = .established (.beginningOfDay ⟨2025, 3, 20, by decide +kernel⟩) := by decide +kernel
example : appliesFrom .established ⟨2024, 10, 30, by decide +kernel⟩ (some ⟨2024, 10, 30, by decide +kernel⟩) = .established := by decide +kernel
example : appliesFrom .established ⟨2024, 10, 30, by decide +kernel⟩ (some ((⟨2024, 10, 30, by decide +kernel⟩ : PlainDate).addDays (-1))) = .ruledOut := by decide +kernel
example : appliesFrom .unverified ⟨2024, 10, 30, by decide +kernel⟩ (some ⟨2024, 10, 30, by decide +kernel⟩) = .unverified := by decide +kernel

-- Reported subject uksi/2024/359
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 1, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : (⟨2024, 12, 11, by decide +kernel⟩ : PlainDate).addDays (21) = ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "139/1" ⟨2025, 1, 1, by decide +kernel⟩ = some ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "1" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "2" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "3" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "7" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "57" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "127" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject uksi/2024/362
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/386
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 7, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/422
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.annotationOnly, none⟩] = .unverified := by decide +kernel
example : assumedMakingDay .established .established (some ⟨2026, 3, 24, by decide +kernel⟩) = some (.onDay ⟨2026, 3, 24, by decide +kernel⟩) := by decide +kernel
example : assumedMakingDay .unverified .established (some ⟨2026, 3, 24, by decide +kernel⟩) = none := by decide +kernel
example : compareEndingDate (some (.onDay ⟨2026, 3, 24, by decide +kernel⟩)) (some ⟨2026, 3, 24, by decide +kernel⟩) = .sameNamedDay := by decide +kernel

-- Reported subject uksi/2024/479
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.conflictingIdentity, (some (.onDay ⟨2025, 5, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2024/529
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 5, 13, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/566
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.annotationOnly, none⟩] = .unverified := by decide +kernel
example : assumedMakingDay .established .established (some ⟨2024, 7, 25, by decide +kernel⟩) = some (.onDay ⟨2024, 7, 25, by decide +kernel⟩) := by decide +kernel
example : assumedMakingDay .unverified .established (some ⟨2024, 7, 25, by decide +kernel⟩) = none := by decide +kernel
example : compareEndingDate (some (.onDay ⟨2024, 7, 25, by decide +kernel⟩)) (some ⟨2024, 7, 25, by decide +kernel⟩) = .sameNamedDay := by decide +kernel

-- Reported subject uksi/2024/591
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 8, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/618
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 5, 9, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/650
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 5, 17, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/651
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 5, 17, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/660
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 7, 15, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/677
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 7, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/695
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 7, 31, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/697
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 25, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : (⟨2025, 6, 24, by decide +kernel⟩ : PlainDate).addDays (1) = ⟨2025, 6, 25, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2024/714
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 9, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : (⟨2024, 9, 17, by decide +kernel⟩ : PlainDate).addDays (1) = ⟨2024, 9, 18, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2024/727
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2024, 9, 2, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/733
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 11, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/773
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 7, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/801
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 7, 17, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/814
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/816
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 7, 24, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/835
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 8, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/844
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.personSpecific, (some (.onDay ⟨2026, 10, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : ReplacementCommencement.releaseCommencement "section/23/10" (some .england) .ruledOut .ruledOut .ordinary = .day ⟨2026, 10, 1, by decide +kernel⟩ := by decide +kernel
example : ReplacementCommencement.releaseCommencement "section/23/10" (some .england) .ruledOut .established .ordinary = .excludedSentenceForSection23Ten := by decide +kernel
example : Legislation.SentencingRecall.section23Application ⟨2026, 9, 30, by decide +kernel⟩ ⟨2026, 10, 1, by decide +kernel⟩ ⟨.established, .ruledOut, .ruledOut, .unverified, .ruledOut, .unverified, .unverified⟩ = .established := by decide +kernel
example : Legislation.SentencingRecall.section23Application ⟨2026, 9, 30, by decide +kernel⟩ ⟨2026, 10, 1, by decide +kernel⟩ ⟨.established, .ruledOut, .established, .ruledOut, .ruledOut, .unverified, .unverified⟩ = .ruledOut := by decide +kernel
example : Legislation.SentencingRecall.section23Application ⟨2026, 9, 30, by decide +kernel⟩ ⟨2026, 10, 1, by decide +kernel⟩ ⟨.ruledOut, .established, .ruledOut, .unverified, .established, .established, .established⟩ = .ruledOut := by decide +kernel
example : Legislation.SentencingRecall.section23Application ⟨2026, 9, 30, by decide +kernel⟩ ⟨2026, 10, 1, by decide +kernel⟩ ⟨.ruledOut, .established, .ruledOut, .unverified, .established, .established, .unverified⟩ = .unverified := by decide +kernel

-- Reported subject uksi/2024/848
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 8, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/859
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 8, 20, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/868
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2024, 11, 26, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/869
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 15, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/872
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 3, 31, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2024/895
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 10, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/898
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 15, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/899
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2031, 9, 25, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2024/914
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 9, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2024/942
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 3, 28, by decide +kernel⟩))⟩, ⟨.qualified, (some (.onDay ⟨2025, 3, 28, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2024/975
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2024, 9, 24, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1005
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2027, 1, 1, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2025/1021
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 24, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/103
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.only ["5"]) "5" ⟨2026, 4, 1, by decide +kernel⟩ = some ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2025/1044
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 26, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1048
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 10, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1058
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 10, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/107
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 28, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1125
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 22, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1142
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 11, 3, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1156
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 11, 10, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1224
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 13, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1273
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 12, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1285
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 6, 11, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1315
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 12, 17, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : startFor (.only ["1/5"]) "1/5" ⟨2025, 12, 17, by decide +kernel⟩ = some ⟨2025, 12, 17, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2025/1340
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 1, 9, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : startFor (.only ["1", "9"]) "9" ⟨2026, 1, 9, by decide +kernel⟩ = some ⟨2026, 1, 9, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2025/1373
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 13, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1374
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 9, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/1380
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 1, 16, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/164
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 5, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/166
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 5, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/167
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 5, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/169
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 5, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/185
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : ("article/3" : String) ≠ "section/3" := by decide +kernel

-- Reported subject uksi/2025/243
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 3, 2, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/26
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2035, 1, 13, by decide +kernel⟩))⟩, ⟨.originalClause, (some (.endsDay ⟨2035, 1, 13, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2025/290
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 3, 11, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/295
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 5, 5, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/313
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 3, 27, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/348
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2025/352
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/360
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/368
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 11, 2, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/371
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.annotationOnly, none⟩] = .unverified := by decide +kernel
example : assumedMakingDay .established .established (some ⟨2025, 10, 9, by decide +kernel⟩) = some (.onDay ⟨2025, 10, 9, by decide +kernel⟩) := by decide +kernel
example : assumedMakingDay .unverified .established (some ⟨2025, 10, 9, by decide +kernel⟩) = none := by decide +kernel
example : compareEndingDate (some (.onDay ⟨2025, 10, 9, by decide +kernel⟩)) (some ⟨2025, 10, 9, by decide +kernel⟩) = .sameNamedDay := by decide +kernel

-- Reported subject uksi/2025/372
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 1, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2025/43
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 2, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/449
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.conflictingIdentity, (some (.onDay ⟨2026, 5, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2025/453
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 8, 2, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/469
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 4, 9, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/511
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2035, 4, 24, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2025/534
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 5, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/547
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 2, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/593
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 5, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/594
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 16, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/601
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 6, 4, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/602
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 6, 4, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/61
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 1, 27, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/621
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 5, 29, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/637
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 27, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/689
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.conflictingIdentity, (some (.onDay ⟨2025, 6, 16, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2025/693
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 16, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/696
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 18, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/711
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2035, 6, 18, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject uksi/2025/723
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 23, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/759
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 6, 30, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : (⟨2026, 6, 29, by decide +kernel⟩ : PlainDate).addDays (1) = ⟨2026, 6, 30, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2025/773
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 30, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/774
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 2, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/777
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 6, 29, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/799
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.differentSubject, (some (.onDay ⟨2025, 7, 4, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : ("uksi/2025/799" : String) ≠ "uksi/2025/800" := by decide +kernel

-- Reported subject uksi/2025/820
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 10, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/822
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 2, 19, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/826
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 12, 29, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/832
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 11, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/833
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.personSpecific, (some (.onDay ⟨2026, 3, 31, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : Legislation.SentencingRecall.appointment (some .england) .established .ruledOut .unverified .unclassified .unverified = .established ⟨2026, 3, 31, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 1 = ⟨2026, 3, 31, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 1701 = ⟨2026, 3, 31, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 1702 = ⟨2026, 4, 14, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 2128 = ⟨2026, 4, 14, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 2129 = ⟨2026, 4, 21, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 2576 = ⟨2026, 4, 21, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 2577 = ⟨2026, 4, 28, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 3304 = ⟨2026, 4, 28, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 3305 = ⟨2026, 5, 5, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 4438 = ⟨2026, 5, 5, by decide +kernel⟩ := by decide +kernel
example : Legislation.SentencingRecall.relevantDay 4439 = ⟨2026, 5, 12, by decide +kernel⟩ := by decide +kernel

-- Reported subject uksi/2025/849
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 17, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/851
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 22, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/854
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 28, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/879
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 6, 4, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/880
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 23, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/885
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 12, 10, by decide +kernel⟩))⟩, ⟨.originalClause, (some (.onDay ⟨2025, 7, 17, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/886
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 12, 10, by decide +kernel⟩))⟩, ⟨.originalClause, (some (.onDay ⟨2025, 7, 17, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/892
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 11, 6, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/895
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.namedDespiteFootnote, (some (.onDay ⟨2025, 7, 23, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : ("uksi/2025/696" : String) ≠ "uksi/2025/895" := by decide +kernel

-- Reported subject uksi/2025/899
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.conflictingIdentity, (some (.onDay ⟨2025, 12, 10, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2025/907
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 5, 14, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/911
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 7, 23, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/912
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 8, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/914
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 3, 23, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/924
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.conflictingIdentity, (some (.onDay ⟨2025, 9, 19, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject uksi/2025/926
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 9, 4, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/954
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 8, 12, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject uksi/2025/986
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 10, 1, by decide +kernel⟩))⟩] = .established := by decide +kernel
example : startFor (.except ["2"]) "4" ⟨2026, 10, 1, by decide +kernel⟩ = some ⟨2026, 10, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["2"]) "2" ⟨2026, 10, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject uksi/2025/992
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2027, 1, 1, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject wsi/2024/1119
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 10, 7, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject wsi/2024/1256
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 12, 14, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : startFor (.only ["1", "21", "22"]) "21/j" ⟨2025, 12, 14, by decide +kernel⟩ = some ⟨2025, 12, 14, by decide +kernel⟩ := by decide +kernel

-- Reported subject wsi/2024/1325
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 12, 14, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : startFor (.only ["1", "21", "22"]) "21/k" ⟨2025, 12, 14, by decide +kernel⟩ = some ⟨2025, 12, 14, by decide +kernel⟩ := by decide +kernel

-- Reported subject wsi/2024/17
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2024, 4, 28, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : startFor .all "3/g" ⟨2024, 4, 28, by decide +kernel⟩ = some ⟨2024, 4, 28, by decide +kernel⟩ := by decide +kernel

-- Reported subject wsi/2024/244
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 1, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject wsi/2024/390
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 4, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : startFor .all "44/1" ⟨2025, 4, 1, by decide +kernel⟩ = some ⟨2025, 4, 1, by decide +kernel⟩ := by decide +kernel

-- Reported subject wsi/2024/400
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 1, 1, by decide +kernel⟩))⟩] = .unverified := by decide +kernel
example : (⟨2024, 12, 11, by decide +kernel⟩ : PlainDate).addDays (21) = ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "139/1" ⟨2025, 1, 1, by decide +kernel⟩ = some ⟨2025, 1, 1, by decide +kernel⟩ := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "1" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "2" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "3" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "7" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "57" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel
example : startFor (.except ["1", "2", "3", "7", "57", "127"]) "127" ⟨2025, 1, 1, by decide +kernel⟩ = none := by decide +kernel

-- Reported subject wsi/2024/953
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.endsDay ⟨2031, 10, 6, by decide +kernel⟩))⟩] = .ruledOut := by decide +kernel

-- Reported subject wsi/2025/1016
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2026, 3, 6, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject wsi/2025/260
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.qualified, (some (.onDay ⟨2025, 3, 27, by decide +kernel⟩))⟩] = .unverified := by decide +kernel

-- Reported subject wsi/2025/308
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2025, 5, 20, by decide +kernel⟩))⟩] = .established := by decide +kernel

-- Reported subject wsi/2025/440
example : anyEnd ⟨2026, 12, 11, by decide +kernel⟩ [⟨.originalClause, (some (.onDay ⟨2026, 4, 8, by decide +kernel⟩))⟩] = .established := by decide +kernel
