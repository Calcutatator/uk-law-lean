import Std

namespace WelshSmokeRepeats

def substitute : List String → List String
  | "Secretary" :: "of" :: "State" :: rest => ["the", "relevant", "national", "authority"] ++ substitute rest
  | word :: rest => word :: substitute rest
  | [] => []

def repeatedArticles : List String → Nat
  | first :: second :: rest =>
    (if (first == "The" || first == "the") && second == "the" then 1 else 0) + repeatedArticles (second :: rest)
  | _ => 0

def before4 : List String := ["The", "Secretary", "of", "State", "may", "by", "regulations", "amend", "this", "paragraph", "so", "as", "to", "amend", "the", "grounds", "of", "objection", "listed", "in", "sub-paragraph", "(2)."]
def after4 : List String := ["The", "the", "relevant", "national", "authority", "may", "by", "regulations", "amend", "this", "paragraph", "so", "as", "to", "amend", "the", "grounds", "of", "objection", "listed", "in", "sub-paragraph", "(2)."]
example : substitute before4 = after4 ∧ repeatedArticles after4 = 1 := by
  decide +kernel

def before5 : List String := ["Before", "making", "regulations", "under", "sub-paragraph", "(4)", "the", "Secretary", "of", "State", "must", "consult", "anyone", "that", "the", "Secretary", "of", "State", "considers", "may", "have", "an", "interest", "in", "the", "proposed", "regulations."]
def after5 : List String := ["Before", "making", "regulations", "under", "sub-paragraph", "(4)", "the", "the", "relevant", "national", "authority", "must", "consult", "anyone", "that", "the", "the", "relevant", "national", "authority", "considers", "may", "have", "an", "interest", "in", "the", "proposed", "regulations."]
example : substitute before5 = after5 ∧ repeatedArticles after5 = 2 := by
  decide +kernel
end WelshSmokeRepeats
