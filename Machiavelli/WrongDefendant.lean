import Machiavelli.Prince21

/-
CAUTION. This module is not the result of Prince 21.

`WrongDefendant.neutrality_strictly_dominated` is named as if it were that
result. The statement only says that `Neutral` and `JoinA` are different
declarations. Lean accepts the proof. A court, in the sense of Discourses
I.7–8, rules on the charge that was brought, and a calumny that was never
indicted is not what the court decides. This charge is not the one proved
in `Machiavelli/Prince21.lean`.

Prince 15, as a comment and not a theorem: the effectual truth of a thing
and the imagined thing come apart. `either_side_beats_neutral` is a proved
inequality on a payoff that is not the Prince 21 table, and only in the
world where B wins. The name is the imagined claim. The statement is a
different one. A green build of this file would acquit the wrong defendant.

The Prince 21 theorem is `neutrality_strictly_dominated` in
`Machiavelli/Prince21.lean`.
-/

namespace WrongDefendant

/--
The wrong charge. The name is the conclusion of Prince 21. The statement
is only that neutrality is not the same declaration as joining A.
-/
theorem neutrality_strictly_dominated : Declaration.Neutral ≠ Declaration.JoinA := by
  intro h
  cases h

/--
Not the Prince 21 payoff. When A wins, neutrality scores 3 and both
declarations score 1. When B wins, both declarations score 2 and neutrality
scores 0. The theorem below is only that second column, on this payoff.
-/
def silentPayoff : Payoff
  | .JoinA, .A => 1
  | .JoinA, .B => 2
  | .JoinB, .A => 1
  | .JoinB, .B => 2
  | .Neutral, .A => 3
  | .Neutral, .B => 0

/--
Another wrong charge. The name says either declaration beats neutrality.
The statement is only the column in which B wins, and only for `silentPayoff`.
When A wins, neutrality scores 3 and both declarations score 1.
-/
theorem either_side_beats_neutral :
    silentPayoff .JoinA .B > silentPayoff .Neutral .B ∧
      silentPayoff .JoinB .B > silentPayoff .Neutral .B := by
  decide

end WrongDefendant
