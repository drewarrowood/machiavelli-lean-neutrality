# Axioms

Toolchain `leanprover/lean4:v4.36.0`. The commands are in `Machiavelli/Axioms.lean`. This is the output of `lake env lean Machiavelli/Axioms.lean`:

```
'neutrality_strictly_dominated' does not depend on any axioms
'irresolute_neutrality_is_worse' does not depend on any axioms
'prince21Payoff_satisfies' does not depend on any axioms
'prince21Payoff_dominated' does not depend on any axioms
'spared_refutes_dominance' does not depend on any axioms
'sparedPayoff_satisfies' does not depend on any axioms
'sparedPayoff_joinB_not_above_neutral_A' does not depend on any axioms
'sparedPayoff_not_dominated' does not depend on any axioms
```

The premises are the hypotheses `Prince21` and `VictorSparesNeutral`, not kernel axioms. `Machiavelli/WrongDefendant.lean` is a caution, not a main theorem, and is omitted from the printout on purpose.
