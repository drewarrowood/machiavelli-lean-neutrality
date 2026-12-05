/-
The Prince, chapter 21, as a comparison of payoffs.

A small state S chooses `JoinA`, `JoinB`, or `Neutral`. The world names
exactly one victor, `A` or `B`. There is no third neighbor and no draw.

The premises are not facts about the Achaeans, Antiochus, or the Romans.
Prince 21 uses that episode, from Livy, as the illustration. Here A and B
are the two neighbors. The premises are inequalities on a payoff, read off
the chapter and not quoted from it.

Whoever wins, the state that joined the victor is strictly more usefully
placed than the state that stayed neutral: the victor has reason to favor
a friend, and treats the neutral as prey. Whoever wins, the state that
joined the vanquished is strictly more usefully placed than the neutral:
the loser is a companion in adversity, and has no reason to shelter a state
that did not share his fate. From those two inequalities, both declarations
strictly dominate neutrality, whichever side wins.

Irresolute princes take the neutral path to escape a present danger. Under
these premises that path is strictly worse than either declaration. The
chapter says this usually ruins them. "Usually" is not a quantifier here.
-/

inductive Declaration : Type where
  | JoinA
  | JoinB
  | Neutral
  deriving DecidableEq, Repr

/-- Exactly one of A or B wins. The constructors are the two possible worlds. -/
inductive Victor : Type where
  | A
  | B
  deriving DecidableEq, Repr

/-- The two neighbors are not both the victor. -/
theorem Victor.A_ne_B : Victor.A ≠ Victor.B := by
  intro h
  cases h

/-- The declaration S makes when it takes the side of `v`. -/
def Declaration.join : Victor → Declaration
  | .A => .JoinA
  | .B => .JoinB

/-- The neighbor who loses when `v` wins. -/
def Victor.other : Victor → Victor
  | .A => .B
  | .B => .A

theorem Declaration.join_A : Declaration.join .A = .JoinA := rfl

theorem Declaration.join_B : Declaration.join .B = .JoinB := rfl

theorem Victor.other_A : Victor.other .A = .B := rfl

theorem Victor.other_B : Victor.other .B = .A := rfl

/-- Higher is more useful to S. The function is a parameter, not a measurement. -/
abbrev Payoff := Declaration → Victor → Nat

/--
Prince 21, as two strict comparisons.

`friend_beats_neutral`: the victor favors the state that joined him, and
the neutral is prey, so joining the victor is strictly more useful.

`companion_beats_neutral`: the vanquished shelters a companion in adversity,
and has no reason to shelter the neutral, so joining the vanquished is
strictly more useful than neutrality.
-/
structure Prince21 (u : Payoff) : Prop where
  friend_beats_neutral :
    ∀ v : Victor, u (Declaration.join v) v > u .Neutral v
  companion_beats_neutral :
    ∀ v : Victor, u (Declaration.join v.other) v > u .Neutral v

/--
Both ways of declaring are strictly more useful than neutrality, for every
possible victor. This is the claim that declaring either side always beats
remaining neutral.
-/
def NeutralityStrictlyDominated (u : Payoff) : Prop :=
  ∀ v : Victor, u .JoinA v > u .Neutral v ∧ u .JoinB v > u .Neutral v

/--
Under the Prince 21 premises, neutrality is strictly dominated.

The case split is the argument. When A wins, `JoinA` is the friend and
`JoinB` is the companion. When B wins, the roles swap. Each role is strictly
more useful than `Neutral` by the matching premise.
-/
theorem neutrality_strictly_dominated {u : Payoff} (h : Prince21 u) :
    NeutralityStrictlyDominated u := by
  intro v
  cases v with
  | A =>
    constructor
    · have hfriend : u (Declaration.join .A) .A > u .Neutral .A :=
        h.friend_beats_neutral .A
      rw [Declaration.join_A] at hfriend
      exact hfriend
    · have hcomp : u (Declaration.join (Victor.other .A)) .A > u .Neutral .A :=
        h.companion_beats_neutral .A
      rw [Victor.other_A, Declaration.join_B] at hcomp
      exact hcomp
  | B =>
    constructor
    · have hcomp : u (Declaration.join (Victor.other .B)) .B > u .Neutral .B :=
        h.companion_beats_neutral .B
      rw [Victor.other_B, Declaration.join_A] at hcomp
      exact hcomp
    · have hfriend : u (Declaration.join .B) .B > u .Neutral .B :=
        h.friend_beats_neutral .B
      rw [Declaration.join_B] at hfriend
      exact hfriend

/--
Irresolute princes choose neutrality to escape a present danger. Under
`Prince21` that choice is strictly dominated, whichever neighbor wins.
-/
theorem irresolute_neutrality_is_worse {u : Payoff} (h : Prince21 u) :
    NeutralityStrictlyDominated u :=
  neutrality_strictly_dominated h

/--
Concrete Prince 21 payoffs. `2` is the victor's friend, `1` the companion
in adversity, `0` the neutral treated as prey.

|             | A wins | B wins |
| `JoinA`     | 2      | 1      |
| `JoinB`     | 1      | 2      |
| `Neutral`   | 0      | 0      |
-/
def prince21Payoff : Payoff
  | .JoinA, .A => 2
  | .JoinA, .B => 1
  | .JoinB, .A => 1
  | .JoinB, .B => 2
  | .Neutral, _ => 0

theorem prince21Payoff_satisfies : Prince21 prince21Payoff where
  friend_beats_neutral := by
    intro v
    cases v <;> decide
  companion_beats_neutral := by
    intro v
    cases v <;> decide

theorem prince21Payoff_dominated : NeutralityStrictlyDominated prince21Payoff :=
  neutrality_strictly_dominated prince21Payoff_satisfies
