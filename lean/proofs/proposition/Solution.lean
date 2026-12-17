import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  have hleft : ballantinePartitionAtLeast 3 13 [9, 2, 2] := by
    unfold ballantinePartitionAtLeast
    decide
  have hright : ballantinePartitionAtLeast 3 13 [6, 6, 1] := by
    unfold ballantinePartitionAtLeast
    decide
  have hleftImage : ballantineElementaryImage 3 [9, 2, 2] = (([36] : List ℕ) : Multiset ℕ) := by
    rfl
  have hrightImage : ballantineElementaryImage 3 [6, 6, 1] = (([36] : List ℕ) : Multiset ℕ) := by
    rfl
  have hne : ([9, 2, 2] : List ℕ) ≠ [6, 6, 1] := by decide
  exact hne (conjecture 3 13 (by decide) [9, 2, 2] [6, 6, 1] hleft hright
    (hleftImage.trans hrightImage.symm))
