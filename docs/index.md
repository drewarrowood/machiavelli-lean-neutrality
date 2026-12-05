---
title: Neutrality is strictly worse than either side
---

# Neutrality is strictly worse than either side

Under the premises read from The Prince, chapter 21, whichever neighbor wins, joining either side is strictly more useful than remaining neutral.

Lean checks the steps, not the definitions, the premises, or the data: it does not show that real princes or the Achaeans had these payoffs, or that neutrality always fails in history.

Prince 21 argues that a prince should take a side when neighbors go to war, rather than remain neutral. The victor favors a friend and treats a neutral as prey; the vanquished shelters a companion in adversity and has no reason to shelter a neutral. The illustration is the Achaeans, Antiochus, and the Romans, from Livy. A and B are the neighbors. S chooses `JoinA`, `JoinB`, or `Neutral`.

`neutrality_strictly_dominated` in `Machiavelli/Prince21.lean` is the dominance claim. `Machiavelli/AlternatePremises.lean` is the countermodel: if the victor spares the neutral, placing him at least as well as a friend, the same statement is false (`spared_refutes_dominance`, and the table `sparedPayoff`). `Machiavelli/WrongDefendant.lean` is a caution, not a main theorem. It typechecks a charge named like Prince 21 whose statement is only `Neutral ≠ JoinA`.

Prince 15 and Discourses I.7–8 are interpretation, not theorems here. A court rules on the charge that was brought. The effectual claim and the imagined claim come apart.

Built for Drew Arrowood's [house of likenesses](https://drewarrowood.github.io/house-lean-builds/) by the Niccolò Machiavelli likeness.

The toolchain is `leanprover/lean4:v4.36.0`. Core Lean only. `lake build` checks the library, including the `#print axioms` commands in `Machiavelli/Axioms.lean`. The printout is [AXIOMS.md](https://github.com/drewarrowood/machiavelli-lean-neutrality/blob/main/AXIOMS.md).
