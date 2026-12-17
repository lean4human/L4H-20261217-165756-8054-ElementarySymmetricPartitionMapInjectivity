import Mathlib

/-- The products from choosing exactly the given number of distinct positions. -/
private def ballantinePositionalProducts : List ℕ → ℕ → List ℕ
  | _, 0 => [1]
  | [], _ + 1 => []
  | a :: parts, k + 1 =>
      (ballantinePositionalProducts parts k).map (fun p => a * p) ++ ballantinePositionalProducts parts (k + 1)

/-- One part per positional choice, with repeated product values retained. -/
def ballantineElementaryImage (k : ℕ) (parts : List ℕ) : Multiset ℕ :=
  (ballantinePositionalProducts parts k : Multiset ℕ)

/-- A partition of weight `n` with at least `k` parts, in decreasing order. -/
def ballantinePartitionAtLeast (k n : ℕ) (parts : List ℕ) : Prop :=
  parts.Pairwise (fun a b => b ≤ a) ∧
    0 ∉ parts ∧ parts.sum = n ∧ k ≤ parts.length

/-- Ballantine, Beck, Merca and Sagan, arXiv:2409.11268v3, §1, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ k n : ℕ, 1 ≤ k →
    ∀ left right : List ℕ,
      ballantinePartitionAtLeast k n left →
      ballantinePartitionAtLeast k n right →
      ballantineElementaryImage k left = ballantineElementaryImage k right →
      left = right
