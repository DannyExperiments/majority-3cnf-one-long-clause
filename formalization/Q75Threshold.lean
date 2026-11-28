import Std
namespace MajorityThreshold

/-- Count accepting extensions after branching on Akmal's selector.
Each original assignment sees the same list of fresh-bit assignments.
With selector false, acceptance is exactly the original predicate.
With selector true, the long clause requires a nonzero fresh-bit word. -/
def extensions {α β : Type} (xs : List α) (ys : List β)
    (accept : α → Bool) (nonzero : β → Bool) : Nat :=
  xs.foldr (fun x rest =>
    (if accept x then ys.length else 0) + (ys.filter nonzero).length + rest) 0

theorem count_extensions {α β : Type} (xs : List α) (ys : List β)
    (accept : α → Bool) (nonzero : β → Bool) :
    extensions xs ys accept nonzero =
      (xs.filter accept).length * ys.length + xs.length * (ys.filter nonzero).length := by
  induction xs with
  | nil => simp [extensions]
  | cons x xs ih =>
    change (if accept x then _ else 0) + _ + extensions xs ys accept nonzero = _
    rw [ih]
    cases h : accept x <;> simp [h, Nat.succ_mul] <;> omega

/-- If the all-zero word appears exactly once, inclusive majority over the two
selector branches is equivalent to the original dyadic threshold. -/
theorem inclusive_selector {α β : Type} (xs : List α) (ys : List β)
    (accept : α → Bool) (nonzero : β → Bool)
    (one_zero : (ys.filter nonzero).length + 1 = ys.length) :
    xs.length * ys.length ≤ extensions xs ys accept nonzero ↔
      xs.length ≤ (xs.filter accept).length * ys.length := by
  rw [count_extensions]
  have h : xs.length * ys.length = xs.length * (ys.filter nonzero).length + xs.length := by
    rw [← one_zero, Nat.mul_succ]
  omega

/-- Padding a joined graph shifts an arbitrary threshold T to the power 2^b.
The arguments are counts of independent sets; the empty set is shared. -/
theorem padded_threshold (count T b : Nat) (fits : T ≤ 2^b) :
    2^b ≤ count + (2^b - T + 1) - 1 ↔ T ≤ count := by omega

#print axioms inclusive_selector
#print axioms padded_threshold
end MajorityThreshold
