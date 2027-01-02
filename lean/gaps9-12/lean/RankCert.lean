import PeriodLemma

/-!
# RankCert: Finite-graph rank & iterated-pruning walk certificate

Proves that any infinite walk in a finite directed graph passing `checkDead`, `checkRank`,
and `checkCycles` eventually settles on one designated cycle and yields either
`EvWhite f` or an odd least eventual period `p > 1` for its readout `f`.

Core Lean 4 only. Zero `sorry`, zero `admit`, zero `native_decide`.
-/

set_option autoImplicit false

namespace Gaps9To12

open Ruliology.CellularAutomata.Rule30LeftReset

/-- Bounded universal check over `0 .. n - 1`. -/
def allFin : Nat → (Nat → Bool) → Bool
  | 0, _ => true
  | n + 1, p => p n && allFin n p

/-- Bounded existential check over `0 .. n - 1`. -/
def anyFin : Nat → (Nat → Bool) → Bool
  | 0, _ => false
  | n + 1, p => p n || anyFin n p

theorem allFin_eq_true : ∀ (n : Nat) (p : Nat → Bool),
    allFin n p = true ↔ ∀ i, i < n → p i = true
  | 0, _ => by simp [allFin]
  | n + 1, p => by
    simp only [allFin, Bool.and_eq_true, allFin_eq_true n p]
    constructor
    · rintro ⟨hn, hlt⟩ i hi
      by_cases heq : i = n
      · subst heq; exact hn
      · exact hlt i (by omega)
    · intro h
      exact ⟨h n (by omega), fun i hi => h i (by omega)⟩

theorem anyFin_eq_true : ∀ (n : Nat) (p : Nat → Bool),
    anyFin n p = true ↔ ∃ i, i < n ∧ p i = true
  | 0, _ => by simp [anyFin]
  | n + 1, p => by
    simp only [anyFin, Bool.or_eq_true, anyFin_eq_true n p]
    constructor
    · rintro (hn | ⟨i, hi, hp⟩)
      · exact ⟨n, by omega, hn⟩
      · exact ⟨i, by omega, hp⟩
    · rintro ⟨i, hi, hp⟩
      by_cases heq : i = n
      · subst heq; exact Or.inl hp
      · exact Or.inr ⟨i, by omega, hp⟩

/-- Iterate a function `k` times. -/
def iter (f : Nat → Nat) : Nat → Nat → Nat
  | 0, x => x
  | k + 1, x => iter f k (f x)

theorem iter_succ (f : Nat → Nat) (k x : Nat) : iter f (k + 1) x = iter f k (f x) := rfl

theorem iter_succ_right (f : Nat → Nat) : ∀ k x, iter f (k + 1) x = f (iter f k x)
  | 0, _ => rfl
  | k + 1, x => iter_succ_right f k (f x)

theorem iter_add (f : Nat → Nat) : ∀ m n x, iter f (m + n) x = iter f n (iter f m x)
  | 0, n, x => by simp [iter]
  | m + 1, n, x => by
    have : m + 1 + n = (m + n) + 1 := by omega
    rw [this, iter_succ, iter_add f m n (f x), ← iter_succ]

/-- Certificate data for a finite directed graph on `0 .. N - 1`. -/
structure GraphCert where
  N : Nat
  dead : Nat → Bool
  delta : Nat → Nat
  rank : Nat → Nat
  inCyc : Nat → Bool
  cycNext : Nat → Nat
  cycPer : Nat → Nat
  isWhite : Nat → Bool

/-- Check 1 (iterated pruning): every edge out of a dead state goes to a dead state
    with strictly smaller deletion round `delta`. -/
def checkDead (edge : Nat → Nat → Bool) (c : GraphCert) : Bool :=
  allFin c.N fun u =>
    !c.dead u || allFin c.N fun v =>
      !edge u v || (c.dead v && decide (c.delta v < c.delta u))

/-- Check 2 (live rank descent): every edge between live states either strictly lowers `rank`
    or is a designated cycle step `u → cycNext u` keeping `rank` equal. -/
def checkRank (edge : Nat → Nat → Bool) (c : GraphCert) : Bool :=
  allFin c.N fun u =>
    c.dead u || allFin c.N fun v =>
      c.dead v || !edge u v ||
        (decide (c.rank v < c.rank u) ||
         (c.inCyc u && (v == c.cycNext u) && (c.rank v == c.rank u)))

/-- Check 3 (cycle closure and readout): every designated cycle state `s` returns to `s`
    in `P = cycPer s > 0` steps of `cycNext`, and its readout word is either all-white
    (`isWhite s = true`) or has odd least period `P > 1` (`isWhite s = false`). -/
def checkCycles (read : Nat → Nat → Bool) (c : GraphCert) : Bool :=
  allFin c.N fun s =>
    !c.inCyc s ||
      let P := c.cycPer s
      decide (0 < P) && (iter c.cycNext P s == s) &&
      if c.isWhite s then
        allFin P fun i => !read (iter c.cycNext i s) (c.cycNext (iter c.cycNext i s))
      else
        decide (P % 2 = 1) && decide (1 < P) &&
        allFin P fun q =>
          decide (q = 0) ||
          anyFin P fun i =>
            read (iter c.cycNext i s) (c.cycNext (iter c.cycNext i s)) !=
            read (iter c.cycNext ((i + q) % P) s) (c.cycNext (iter c.cycNext ((i + q) % P) s))

/-- No infinite walk in a graph passing `checkDead` can ever visit a dead state. -/
theorem walk_never_dead {edge : Nat → Nat → Bool} {c : GraphCert}
    (hdead : checkDead edge c = true)
    {v : Nat → Nat} {T : Nat}
    (hlt : ∀ t, T ≤ t → v t < c.N)
    (hedge : ∀ t, T ≤ t → edge (v t) (v (t + 1)) = true) :
    ∀ t, T ≤ t → c.dead (v t) = false := by
  have haux : ∀ d t, T ≤ t → c.delta (v t) = d → c.dead (v t) = false := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro t ht hd
      cases hdu : c.dead (v t)
      · rfl
      · exfalso
        have h1 := (allFin_eq_true c.N _).mp hdead (v t) (hlt t ht)
        simp only [hdu, Bool.not_true, Bool.false_or] at h1
        have h2 := (allFin_eq_true c.N _).mp h1 (v (t + 1)) (hlt (t + 1) (by omega))
        have he := hedge t ht
        simp only [he, Bool.not_true, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at h2
        have hnext := ih (c.delta (v (t + 1))) (by omega) (t + 1) (by omega) rfl
        rw [hnext] at h2
        exact Bool.noConfusion h2.1
  intro t ht
  exact haux (c.delta (v t)) t ht rfl

/-- A non-increasing `Nat`-valued sequence on `t ≥ T` is eventually constant. -/
theorem eventually_const_of_nonincreasing {r : Nat → Nat} {T : Nat}
    (hmono : ∀ t, T ≤ t → r (t + 1) ≤ r t) :
    ∃ T', T ≤ T' ∧ ∀ t, T' ≤ t → r t = r T' := by
  have hle : ∀ t s, T ≤ t → t ≤ s → r s ≤ r t := by
    intro t s ht hts
    obtain ⟨k, rfl⟩ : ∃ k, s = t + k := ⟨s - t, by omega⟩
    induction k with
    | zero => exact Nat.le_refl _
    | succ k ih =>
      have : t + (k + 1) = (t + k) + 1 := by omega
      rw [this]
      exact Nat.le_trans (hmono (t + k) (by omega)) (ih (by omega))
  have haux : ∀ m t, T ≤ t → r t = m → ∃ T', T ≤ T' ∧ ∀ s, T' ≤ s → r s = r T' := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro t ht hm
      by_cases hall : ∀ s, t ≤ s → r s = m
      · exact ⟨t, ht, fun s hs => by rw [hall s hs, hm]⟩
      · have hex : ∃ s, t ≤ s ∧ r s ≠ m := by
          apply Classical.byContradiction
          intro hnot
          apply hall
          intro s hs
          apply Classical.byContradiction
          intro hne
          exact hnot ⟨s, hs, hne⟩
        obtain ⟨s, hts, hne⟩ := hex
        have hlt : r s < m := by
          have := hle t s ht hts
          omega
        exact ih (r s) hlt s (by omega) rfl
  exact haux (r T) T (Nat.le_refl T) rfl

/-- **Master soundness theorem:** an infinite walk in a finite graph passing `checkDead`,
    `checkRank`, and `checkCycles` forces its readout `f` to be either eventually white
    or to have an odd least eventual period `p > 1`. -/
theorem walk_cert_sound {edge : Nat → Nat → Bool} {read : Nat → Nat → Bool} {c : GraphCert}
    (hdead : checkDead edge c = true)
    (hrank : checkRank edge c = true)
    (hcyc  : checkCycles read c = true)
    {v : Nat → Nat} {f : Nat → Bool} {T : Nat}
    (hlt   : ∀ t, T ≤ t → v t < c.N)
    (hedge : ∀ t, T ≤ t → edge (v t) (v (t + 1)) = true)
    (hread : ∀ t, T ≤ t → f t = read (v t) (v (t + 1))) :
    EvWhite f ∨ ∃ p : Nat, p % 2 = 1 ∧ 1 < p ∧ LeastEvPeriod f p := by
  have hlive : ∀ t, T ≤ t → c.dead (v t) = false := walk_never_dead hdead hlt hedge
  have hstep : ∀ t, T ≤ t →
      c.rank (v (t + 1)) < c.rank (v t) ∨
      (c.inCyc (v t) = true ∧ v (t + 1) = c.cycNext (v t) ∧ c.rank (v (t + 1)) = c.rank (v t)) := by
    intro t ht
    have h1 := (allFin_eq_true c.N _).mp hrank (v t) (hlt t ht)
    rw [hlive t ht, Bool.false_or] at h1
    have h2 := (allFin_eq_true c.N _).mp h1 (v (t + 1)) (hlt (t + 1) (by omega))
    rw [hlive (t + 1) (by omega), Bool.false_or, hedge t ht, Bool.not_true, Bool.false_or] at h2
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h2
    rcases h2 with hlt_r | ⟨⟨hin, hnxt⟩, heq_r⟩
    · exact Or.inl hlt_r
    · exact Or.inr ⟨hin, hnxt, heq_r⟩
  have hmono : ∀ t, T ≤ t → c.rank (v (t + 1)) ≤ c.rank (v t) := by
    intro t ht
    rcases hstep t ht with hlt_r | ⟨_, _, heq_r⟩
    · omega
    · omega
  obtain ⟨T', hTT', hconst⟩ := eventually_const_of_nonincreasing (r := fun t => c.rank (v t)) hmono
  have hcyc_step : ∀ t, T' ≤ t → c.inCyc (v t) = true ∧ v (t + 1) = c.cycNext (v t) := by
    intro t ht
    rcases hstep t (by omega) with hlt_r | ⟨hin, hnxt, _⟩
    · exfalso
      have h1 := hconst t ht
      have h2 := hconst (t + 1) (by omega)
      omega
    · exact ⟨hin, hnxt⟩
  let s0 := v T'
  have hs0_lt : s0 < c.N := hlt T' hTT'
  have hs0_in : c.inCyc s0 = true := (hcyc_step T' (Nat.le_refl T')).1
  have hv_iter : ∀ k, v (T' + k) = iter c.cycNext k s0 := by
    intro k
    induction k with
    | zero => simp [iter, s0]
    | succ k ih =>
      have h1 : T' + (k + 1) = (T' + k) + 1 := by omega
      rw [h1, (hcyc_step (T' + k) (by omega)).2, ih, iter_succ_right]
  have hcs := (allFin_eq_true c.N _).mp hcyc s0 hs0_lt
  simp only [hs0_in, Bool.not_true, Bool.false_or] at hcs
  let P := c.cycPer s0
  let w : Nat → Bool := fun k => read (iter c.cycNext k s0) (c.cycNext (iter c.cycNext k s0))
  have hf_agree : ∀ k, f (T' + k) = w k := by
    intro k
    rw [hread (T' + k) (by omega), hv_iter k]
    have h1 : T' + k + 1 = T' + (k + 1) := by omega
    rw [h1, hv_iter (k + 1), iter_succ_right]
  by_cases hwh : c.isWhite s0 = true
  · -- White cycle: D (j + 1) is eventually white
    simp only [hwh, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hcs
    rcases hcs with ⟨⟨hP, hret⟩, hall_w⟩
    have hw_per : ∀ i, w (i + P) = w i := by
      intro i
      simp only [w]
      rw [Nat.add_comm i P, iter_add, hret]
    left
    refine ⟨T', fun t ht => ?_⟩
    have ht' : t = T' + (t - T') := by omega
    rw [ht', hf_agree (t - T'), ← periodic_mod hw_per (t - T')]
    have hmod : (t - T') % P < P := Nat.mod_lt _ hP
    have hwb := (allFin_eq_true P _).mp hall_w ((t - T') % P) hmod
    simpa [w] using hwb
  · -- Ether cycle: odd least period P > 1
    rw [ite_eq_right (fun h => False.elim (hwh h))] at hcs; simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hcs
    rcases hcs with ⟨⟨hP, hret⟩, ⟨⟨hodd, hgt1⟩, hmin_b⟩⟩
    have hw_per : ∀ i, w (i + P) = w i := by
      intro i
      simp only [w]
      rw [Nat.add_comm i P, iter_add, hret]
    have hmin_p : ∀ q, 0 < q → q < P → ∃ i, i < P ∧ w i ≠ w ((i + q) % P) := by
      intro q hq hqlt
      have hq_b := (allFin_eq_true P _).mp hmin_b q hqlt
      simp only [Bool.or_eq_true, decide_eq_true_eq] at hq_b
      rcases hq_b with hq0 | hany
      · omega
      · obtain ⟨i, hi, hne⟩ := (anyFin_eq_true P _).mp hany
        simp only [bne_iff_ne] at hne
        exact ⟨i, hi, hne⟩
    exact Or.inr ⟨P, hodd, hgt1, leastEvPeriod_of_periodic_tail hP hw_per hf_agree hmin_p⟩

end Gaps9To12
