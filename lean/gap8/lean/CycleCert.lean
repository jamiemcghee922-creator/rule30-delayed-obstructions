/-!
# CycleCert: Generic finite-orbit exclusion certificates

Purely logical (no computation, no axioms beyond standard Lean) lemmas showing
that if iterating `f` from `s` avoids `target` and reaches a state `c` whose
orbit enters a cycle avoiding `target`, then `iter f n s ≠ target` for all `n : Nat`.

Also includes equivariance transfer (e.g. time-rotation symmetry) and chunked
`avoidChunk` verification for kernel-checked `decide +kernel` certificates.
-/

set_option autoImplicit false

namespace Gap8Cert

/-- Tail-recursive `n`-fold iteration of `f` starting at `s`. -/
def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, s => s
  | n + 1, s => iter f n (f s)

theorem iter_zero {α : Type} (f : α → α) (s : α) : iter f 0 s = s := rfl

theorem iter_succ {α : Type} (f : α → α) (n : Nat) (s : α) :
    iter f (n + 1) s = iter f n (f s) := rfl

theorem iter_add {α : Type} (f : α → α) (m n : Nat) (s : α) :
    iter f (m + n) s = iter f n (iter f m s) := by
  induction m generalizing s with
  | zero => simp [iter]
  | succ m ih =>
    rw [Nat.succ_add, iter_succ, iter_succ, ih (f s)]

theorem iter_succ_right {α : Type} (f : α → α) (n : Nat) (s : α) :
    iter f (n + 1) s = f (iter f n s) := by
  rw [iter_add]; rfl

/-- `ReachesAvoiding f target n s s'` means `n` steps of `f` from `s` land at `s'`
    and none of the `n` visited states `iter f 0 s, ..., iter f (n - 1) s` equals `target`. -/
def ReachesAvoiding {α : Type} (f : α → α) (target : α) (n : Nat) (s s' : α) : Prop :=
  iter f n s = s' ∧ ∀ k, k < n → iter f k s ≠ target

theorem ReachesAvoiding.refl {α : Type} (f : α → α) (target s : α) :
    ReachesAvoiding f target 0 s s :=
  ⟨rfl, fun _ hk => absurd hk (Nat.not_lt_zero _)⟩

theorem ReachesAvoiding.trans {α : Type} {f : α → α} {target : α}
    {n₁ n₂ : Nat} {s₀ s₁ s₂ : α}
    (h₁ : ReachesAvoiding f target n₁ s₀ s₁)
    (h₂ : ReachesAvoiding f target n₂ s₁ s₂) :
    ReachesAvoiding f target (n₁ + n₂) s₀ s₂ := by
  refine ⟨?_, ?_⟩
  · rw [iter_add, h₁.1, h₂.1]
  · intro k hk
    by_cases hkn : k < n₁
    · exact h₁.2 k hkn
    · have hk' : k - n₁ < n₂ := by omega
      have hsplit : k = n₁ + (k - n₁) := by omega
      rw [hsplit, iter_add, h₁.1]
      exact h₂.2 (k - n₁) hk'

theorem ReachesAvoiding.trans_eq {α : Type} {f : α → α} {target : α}
    {n₁ n₂ n : Nat} {s₀ s₁ s₂ : α}
    (h₁ : ReachesAvoiding f target n₁ s₀ s₁)
    (h₂ : ReachesAvoiding f target n₂ s₁ s₂)
    (hn : n₁ + n₂ = n) :
    ReachesAvoiding f target n s₀ s₂ :=
  hn ▸ h₁.trans h₂

/-- If `c` returns to itself in `lam > 0` steps, then `iter f (q * lam + r) c = iter f r c`. -/
theorem iter_cycle_mul {α : Type} {f : α → α} {lam : Nat} {c : α}
    (hcyc : iter f lam c = c) :
    ∀ q r, iter f (q * lam + r) c = iter f r c := by
  intro q
  induction q with
  | zero => intro r; simp
  | succ q ih =>
    intro r
    rw [Nat.succ_mul, Nat.add_right_comm, iter_add, ih, ← iter_add, Nat.add_comm r lam,
      iter_add, hcyc]

/-- A pure cycle avoiding `target` never reaches `target`. -/
theorem never_reaches_of_cycle {α : Type} {f : α → α} {target c : α} {lam : Nat}
    (hpos : 0 < lam)
    (hcyc : ReachesAvoiding f target lam c c) :
    ∀ n, iter f n c ≠ target := by
  intro n
  have hdiv : n = (n / lam) * lam + n % lam := by
    have := Nat.div_add_mod n lam
    rw [Nat.mul_comm] at this
    omega
  rw [hdiv, iter_cycle_mul hcyc.1]
  exact hcyc.2 (n % lam) (Nat.mod_lt n hpos)

/-- A tail avoiding `target` that lands on a state `c` that never reaches `target`
    also never reaches `target`. (Allows sharing a certified cycle across multiple tails.) -/
theorem never_reaches_of_tail {α : Type} {f : α → α} {target s c : α} {mu : Nat}
    (htail : ReachesAvoiding f target mu s c)
    (hc : ∀ n, iter f n c ≠ target) :
    ∀ n, iter f n s ≠ target := by
  intro n
  by_cases hlt : n < mu
  · exact htail.2 n hlt
  · have hsplit : n = mu + (n - mu) := by omega
    rw [hsplit, iter_add, htail.1]
    exact hc (n - mu)

/-- Combined tail + cycle exclusion certificate. -/
theorem never_reaches_of_tail_and_cycle {α : Type} {f : α → α} {target s c : α} {mu lam : Nat}
    (hpos : 0 < lam)
    (htail : ReachesAvoiding f target mu s c)
    (hcyc : ReachesAvoiding f target lam c c) :
    ∀ n, iter f n s ≠ target :=
  never_reaches_of_tail htail (never_reaches_of_cycle hpos hcyc)

/-- Equivariance: if `g` commutes with `f`, then `g` commutes with `iter f n`. -/
theorem iter_comm {α : Type} {f g : α → α} (hcomm : ∀ x, f (g x) = g (f x)) :
    ∀ n s, iter f n (g s) = g (iter f n s) := by
  intro n
  induction n with
  | zero => intro s; rfl
  | succ n ih =>
    intro s
    rw [iter_succ, iter_succ, hcomm, ih]

/-- Symmetry transfer: if `g` commutes with `f`, fixes `target`, and is injective,
    then `never_reaches` transfers from `s` to `g s`. -/
theorem never_reaches_of_equivariant {α : Type} {f g : α → α} {target s : α}
    (hcomm : ∀ x, f (g x) = g (f x))
    (hfix : g target = target)
    (hinj : ∀ x y, g x = g y → x = y)
    (hnever : ∀ n, iter f n s ≠ target) :
    ∀ n, iter f n (g s) ≠ target := by
  intro n heq
  rw [iter_comm hcomm, ← hfix] at heq
  exact hnever n (hinj _ _ heq)

/-- Iterated symmetry transfer for `iter g r s`. -/
theorem never_reaches_of_equivariant_iter {α : Type} {f g : α → α} {target s : α}
    (hcomm : ∀ x, f (g x) = g (f x))
    (hfix : g target = target)
    (hinj : ∀ x y, g x = g y → x = y)
    (hnever : ∀ n, iter f n s ≠ target) :
    ∀ r n, iter f n (iter g r s) ≠ target := by
  intro r
  induction r with
  | zero => exact hnever
  | succ r ih =>
    intro n
    rw [iter_succ_right]
    exact never_reaches_of_equivariant hcomm hfix hinj ih n

/-- Computable chunk checker: steps `f` `n` times from `s`, returning `none` if any
    visited state `iter f k s` (`k < n`) equals `target`, and `some (iter f n s)` otherwise. -/
def avoidChunk {α : Type} [BEq α] (f : α → α) (target : α) : Nat → α → Option α
  | 0, s => some s
  | n + 1, s => if s == target then none else avoidChunk f target n (f s)

/-- Soundness of `avoidChunk`: a `some s'` result proves `ReachesAvoiding f target n s s'`. -/
theorem reachesAvoiding_of_avoidChunk {α : Type} [BEq α] [LawfulBEq α]
    {f : α → α} {target s s' : α} {n : Nat}
    (h : avoidChunk f target n s = some s') :
    ReachesAvoiding f target n s s' := by
  induction n generalizing s with
  | zero =>
    simp only [avoidChunk, Option.some.injEq] at h
    subst h
    exact ReachesAvoiding.refl f target s
  | succ n ih =>
    simp only [avoidChunk] at h
    cases hbeq : (s == target) with
    | true =>
      rw [hbeq] at h
      contradiction
    | false =>
      rw [hbeq] at h
      have hne : s ≠ target := by
        intro heq
        subst heq
        simp at hbeq
      have hrest := ih h
      refine ⟨?_, ?_⟩
      · rw [iter_succ]; exact hrest.1
      · intro k hk
        cases k with
        | zero => exact hne
        | succ k =>
          rw [iter_succ]
          exact hrest.2 k (Nat.lt_of_succ_lt_succ hk)

end Gap8Cert
