import Mathlib

open scoped BigOperators

/-- The rim (`false`) and the hub (`true`) each have cyclic indices modulo `n`. -/
abbrev rozmanRoseVertex (n : ℕ) := Bool × ZMod n

/-- The two same-layer neighbors and the two spoke neighbors of a vertex. -/
def rozmanRosePort {n : ℕ} (a r : ZMod n) (x : rozmanRoseVertex n) :
    Fin 4 → rozmanRoseVertex n :=
  ![(x.1, x.2 + (if x.1 then r else 1)),
    (x.1, x.2 - (if x.1 then r else 1)),
    (!x.1, x.2),
    (!x.1, if x.1 then x.2 + a else x.2 - a)]

/-- The four types of undirected edges of the Rose window graph `Rₙ(a,r)`. -/
def rozmanRoseWindow {n : ℕ} (a r : ZMod n) : SimpleGraph (rozmanRoseVertex n) where
  Adj x y := y ≠ x ∧ ∃ i, rozmanRosePort a r x i = y
  symm := ⟨by
    rintro ⟨b, x⟩ y ⟨hne, i, rfl⟩
    refine ⟨Ne.symm hne, ?_⟩
    fin_cases i
    · exact ⟨1, by simp [rozmanRosePort]⟩
    · exact ⟨0, by simp [rozmanRosePort]⟩
    · exact ⟨2, by simp [rozmanRosePort]⟩
    · exact ⟨3, by cases b <;> simp [rozmanRosePort]⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

instance rozmanRoseWindowDecidableAdj {n : ℕ} (a r : ZMod n) :
    DecidableRel (rozmanRoseWindow a r).Adj := fun x y =>
  inferInstanceAs (Decidable (y ≠ x ∧ ∃ i, rozmanRosePort a r x i = y))

/-- Rozman's family (iii). Here `n = 12 * m` and the graph has `2 * n` vertices. -/
def rozmanFamilyThreeGraph (m : ℕ) (ε : ℤ) : SimpleGraph (rozmanRoseVertex (12 * m)) :=
  rozmanRoseWindow (3 * (m : ZMod (12 * m)) + 2 * (ε : ZMod (12 * m)))
    (3 * (m : ZMod (12 * m)) - (ε : ZMod (12 * m)))

instance rozmanFamilyThreeDecidableAdj (m : ℕ) (ε : ℤ) :
    DecidableRel (rozmanFamilyThreeGraph m ε).Adj :=
  rozmanRoseWindowDecidableAdj _ _

/-- The paper's label set for a graph on `2 * n` vertices. -/
def rozmanRoseLabel (n : ℕ) :=
  {z : ℤ // Odd z ∧ 1 - 2 * (n : ℤ) ≤ z ∧ z ≤ 2 * (n : ℤ) - 1}

/-- Negating a label permutes the symmetric label set. -/
def rozmanRoseLabelNeg (n : ℕ) : Equiv.Perm (rozmanRoseLabel n) where
  toFun z := ⟨-z.val, by
    obtain ⟨ho, hlo, hhi⟩ := z.prop
    exact ⟨ho.neg, by omega, by omega⟩⟩
  invFun z := ⟨-z.val, by
    obtain ⟨ho, hlo, hhi⟩ := z.prop
    exact ⟨ho.neg, by omega, by omega⟩⟩
  left_inv z := Subtype.ext (neg_neg z.val)
  right_inv z := Subtype.ext (neg_neg z.val)

/-- A labeling is self-reverse if its induced sign reversal preserves adjacency. -/
def rozmanHasSelfReverseLabeling (m : ℕ) (ε : ℤ) (hm : 0 < m) : Prop :=
  letI : NeZero (12 * m) := ⟨by omega⟩
  ∃ l : rozmanRoseVertex (12 * m) ≃ rozmanRoseLabel (12 * m),
    (∀ x, ∑ y ∈ (rozmanFamilyThreeGraph m ε).neighborFinset x, (l y).val = 0) ∧
    ∀ x y,
      (rozmanFamilyThreeGraph m ε).Adj
          (l.symm (rozmanRoseLabelNeg _ (l x))) (l.symm (rozmanRoseLabelNeg _ (l y))) ↔
        (rozmanFamilyThreeGraph m ε).Adj x y

/-- Positive existence proposition for the self-reverse question in §5.3. -/
def wishpool_target_prop : Prop :=
  ∃ (m : ℕ) (ε : ℤ) (hm : 0 < m),
    (ε = 1 ∨ ε = -1) ∧
      (m : ℤ) ≡ 2 * ε [ZMOD 8] ∧
      (m ≠ 2 ∨ ε ≠ 1) ∧
      rozmanHasSelfReverseLabeling m ε hm
