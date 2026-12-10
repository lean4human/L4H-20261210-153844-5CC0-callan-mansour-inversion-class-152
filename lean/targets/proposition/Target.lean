import Mathlib.Data.List.GetD
import Mathlib.Data.Set.Card

/-- Select increasing values by rank and read them along a subsequence. -/
def CallanMansourClass152.occurs (pattern word : List ℕ) : Prop :=
  let ranks := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < ranks → value i < value (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ ranks → value i ∈ word) ∧
    (pattern.map value).Sublist word

/-- Counted words have entries bounded by their zero-based positions. -/
def CallanMansourClass152.avoiders (length : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.length = length ∧
    (∀ i < word.length, word.getD i 0 ≤ i) ∧
    ∀ pattern ∈ patterns, ¬ CallanMansourClass152.occurs pattern word}

/-- Callan and Mansour, Conjecture 1, Class 152. Pattern ranks start at one. -/
def wishpool_target_prop : Prop :=
  ∀ length : ℕ,
    (CallanMansourClass152.avoiders length [[1, 2, 1], [2, 1, 1], [2, 1, 3], [3, 2, 1]]).ncard =
      (CallanMansourClass152.avoiders length [[1, 2, 2], [3, 1, 2], [3, 2, 1]]).ncard
