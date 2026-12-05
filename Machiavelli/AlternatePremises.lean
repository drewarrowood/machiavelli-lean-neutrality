import Machiavelli.Prince21

/-
The key premise replaced.

Prince 21 puts the neutral strictly below both declarations: the victor
treats him as prey, and the vanquished will not shelter him. Here the
victor spares the neutral party, so neutrality is no longer prey. The
formal premise is that, whoever wins, the neutral is at least as usefully
placed as the victor's own friend.

Strict dominance asked both declarations to be strictly better than
neutrality in every world. The friend of the victor is one of those
declarations. Any payoff on which the neutral meets or beats that friend
makes the dominance statement false.

"Spares" is not forced, by the word alone, to mean "as well off as a
friend". A weaker mercy, with the neutral still strictly below both sides,
would leave `neutrality_strictly_dominated` standing. This module is the
strong reading on which the theorem fails. The certificate checks that
failure. It does not choose the premise.
-/

/--
Alternate premise. The victor spares the neutral: neutrality is at least as
useful as having joined the winner, so the neutral is not prey.
-/
structure VictorSparesNeutral (u : Payoff) : Prop where
  spared :
    ∀ v : Victor, u .Neutral v ≥ u (Declaration.join v) v

/--
Under the alternate premise, neutrality is not strictly dominated.
`JoinA` when A wins is the victor's friend, and the neutral is at least
that well placed, so `JoinA` is not strictly better.
-/
theorem spared_refutes_dominance {u : Payoff} (h : VictorSparesNeutral u) :
    ¬ NeutralityStrictlyDominated u := by
  intro dom
  have hlt : u .JoinA .A > u .Neutral .A := (dom .A).left
  have hge : u .Neutral .A ≥ u .JoinA .A := by
    have hs : u .Neutral .A ≥ u (Declaration.join .A) .A := h.spared .A
    rw [Declaration.join_A] at hs
    exact hs
  exact Nat.lt_irrefl (u .Neutral .A) (Nat.lt_of_lt_of_le hlt hge)

/--
Same numbers as `prince21Payoff` on the two declarations. The neutral row
is `2`, not `0`: spared, and placed with the victor's friend.

|             | A wins | B wins |
| `JoinA`     | 2      | 1      |
| `JoinB`     | 1      | 2      |
| `Neutral`   | 2      | 2      |
-/
def sparedPayoff : Payoff
  | .JoinA, .A => 2
  | .JoinA, .B => 1
  | .JoinB, .A => 1
  | .JoinB, .B => 2
  | .Neutral, _ => 2

theorem sparedPayoff_satisfies : VictorSparesNeutral sparedPayoff where
  spared := by
    intro v
    cases v <;> decide

/-- When A wins, joining B scores 1 and neutrality scores 2. -/
theorem sparedPayoff_joinB_not_above_neutral_A :
    ¬ sparedPayoff .JoinB .A > sparedPayoff .Neutral .A := by
  decide

/--
Concrete countermodel. The dominance statement is false of `sparedPayoff`.
The table meets `VictorSparesNeutral` (`sparedPayoff_satisfies`), and the
general negation is `spared_refutes_dominance`. The step below is the
failing cell: `JoinB` is not strictly better than `Neutral` when A wins.
-/
theorem sparedPayoff_not_dominated : ¬ NeutralityStrictlyDominated sparedPayoff := by
  intro h
  exact sparedPayoff_joinB_not_above_neutral_A (h .A).right
