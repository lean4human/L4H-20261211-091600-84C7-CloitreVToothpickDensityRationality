import Mathlib

def wishpool_target_prop : Prop :=
  let Vertex := ℕ × ℕ × ℕ
  let aToB : Vertex → Vertex → Bool := fun a b =>
    decide (a.1 = 0 ∧ b.1 = 1 ∧
      ((a.2.1 = b.2.1 ∧ a.2.2 = b.2.2) ∨
        (a.2.1 = b.2.1 + 1 ∧ a.2.2 = b.2.2) ∨
        (a.2.1 = b.2.1 ∧ a.2.2 = b.2.2 + 1)))
  let adjacent : Vertex → Vertex → Bool := fun u v => aToB u v || aToB v u
  let coneMass : ℕ → ℕ := fun r =>
    let domain : List Vertex :=
      (List.range 2).flatMap (fun p =>
        (List.range r).flatMap (fun x =>
          ((List.range r).filter (fun y => decide (2 * x + y + p < r))).map
            (fun y => (p, x, y))))
    let seed := domain.filter (fun v => decide (v = (0, 0, 0)))
    let initial : List Vertex × List Vertex × ℕ := (seed, seed, seed.length)
    let advance : (List Vertex × List Vertex × ℕ) → ℕ → (List Vertex × List Vertex × ℕ) :=
      fun state _ =>
        let touched := state.1
        let frontier := state.2.1
        let proposals : List (Vertex × ℕ) :=
          (domain.filter (fun v => !(touched.contains v))).filterMap (fun v =>
            let count := (frontier.filter (fun u => adjacent u v)).length
            if count = 0 then none else some (v, count))
        let nextBorn := (proposals.filter (fun event => decide (event.2 = 1))).map Prod.fst
        (touched ++ proposals.map Prod.fst, nextBorn, state.2.2 + nextBorn.length)
    ((List.range domain.length).foldl advance initial).2.2
  let density : ℝ :=
    5 / 6 - (1 / 6) * tsum (fun k : ℕ =>
      ((coneMass (2 ^ (k + 1)) : ℝ) - (coneMass (2 ^ (k + 1) - 1) : ℝ)) /
        (4 : ℝ) ^ (k + 1))
  ∃ q : ℚ, (q : ℝ) = density
