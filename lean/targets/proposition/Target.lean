import Mathlib

def wishpool_target_prop : Prop :=
  let isDistinctPartition := fun (length bound : ℕ) (parts : List ℕ) =>
    parts.length = length ∧
      parts.Pairwise (fun left right => right < left) ∧
      ∀ part ∈ parts, 0 < part ∧ part ≤ bound
  let PartitionTriple := List ℕ × List ℕ × List ℕ
  let concatenate := fun (triple : PartitionTriple) =>
    triple.1 ++ triple.2.1 ++ triple.2.2
  let weightedTriples := fun (n p firstBound secondBound thirdBound w : ℕ) =>
    {triple : PartitionTriple //
      isDistinctPartition n firstBound triple.1 ∧
      isDistinctPartition p secondBound triple.2.1 ∧
      isDistinctPartition (n + p) thirdBound triple.2.2 ∧
      (concatenate triple).sum = w}
  let precedesInDominance := fun (parts imageParts : List ℕ) =>
    ∃ (sortedParts sortedImageParts : List ℕ),
      List.Perm parts sortedParts ∧
      List.Perm imageParts sortedImageParts ∧
      sortedParts.Pairwise (fun left right => right ≤ left) ∧
      sortedImageParts.Pairwise (fun left right => right ≤ left) ∧
      ∀ k : ℕ, 1 ≤ k → (sortedParts.take k).sum ≤ (sortedImageParts.take k).sum
  ∀ n p j w : ℕ,
    0 < n → 0 < p → 0 < j →
    n ^ 2 + p ^ 2 + n * p + n + p ≤ w →
    w ≤ (n + p + 2 * j) * (n + p) →
    let domain := weightedTriples n p (n + p + j) (p + j) (n + p + j - 1) w
    let codomain := weightedTriples n p (n + p + j - 1) (p + j - 1) (n + p + j) w
    ∃ f : domain ≃ codomain,
      ∀ triple : domain,
        precedesInDominance (concatenate triple.val) (concatenate (f triple).val)
