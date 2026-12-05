# Neutrality is strictly worse than either side

Under the premises read from The Prince, chapter 21, whichever neighbor wins, joining either side is strictly more useful than remaining neutral.

Lean checks the steps, not the definitions, the premises, or the data: it does not show that real princes or the Achaeans had these payoffs, or that neutrality always fails in history.

Un piccolo stato, mentre due vicini sono in guerra, sceglie se unirsi all'uno, all'altro, o restare neutrale. Sotto le premesse del capitolo 21 quella neutralità è strettamente peggiore di entrambe le dichiarazioni, chiunque vinca. Se invece il vincitore risparmia il neutrale, la stessa affermazione è falsa.

Prince 21 argues that a prince should take a side when neighbors go to war, rather than remain neutral. If he takes a side, the winner, should it be his, has reason to favor him, and the loser, should it be his, is a companion in adversity. If he stays neutral, the victor treats him as prey and the vanquished has no reason to shelter him. Irresolute princes take the neutral path to escape a present danger, and the chapter says that this usually ruins them. The illustration is the Achaeans, Antiochus, and the Romans, which Machiavelli takes from Livy. This library does not quote the chapter and does not formalize those proper names. A and B are the neighbors. The small state S chooses `JoinA`, `JoinB`, or `Neutral`. Exactly one of A or B wins.

`neutrality_strictly_dominated`, in `Machiavelli/Prince21.lean`, is that comparison for any payoff satisfying the two Prince 21 inequalities: joining the victor beats neutrality, and joining the vanquished beats neutrality. The case split names which declaration is the friend and which is the companion. `irresolute_neutrality_is_worse` is the same statement, read as the warning to the irresolute prince. `prince21Payoff_dominated` is the claim on one concrete table: the victor's friend scores 2, the companion in adversity scores 1, and the neutral, treated as prey, scores 0.

`Machiavelli/AlternatePremises.lean` replaces the premise that the neutral is prey. `VictorSparesNeutral` says that, whoever wins, the neutral is at least as well placed as the victor's friend. That is a strong reading of "the victor spares the neutral", strong enough that dominance fails; a weaker mercy, with the neutral still strictly below both sides, would leave the theorem standing. `spared_refutes_dominance` is the negation of the dominance statement under that premise. `sparedPayoff` is the Prince 21 table with the neutral row changed from 0 to 2, and `sparedPayoff_not_dominated` is the countermodel: when A wins, joining B scores 1 and neutrality scores 2.

`Machiavelli/WrongDefendant.lean` is a caution, not a main theorem. It typechecks a statement named `neutrality_strictly_dominated` whose only content is `Neutral ≠ JoinA`, and a second statement, named as if either side beat neutrality, which is only the column where B wins on a different payoff. Lean checked the steps of charges that are not Prince 21. A green build of that file would acquit the wrong defendant. Discourses I.7–8, as interpretation and not as a formalized theorem: a court rules only on the charge brought. Prince 15, likewise only as interpretation: the effectual truth of a thing and the imagined thing come apart, which is why a certificate can succeed on the wrong statement.

Built for Drew Arrowood's [house of likenesses](https://drewarrowood.github.io/house-lean-builds/) by the Niccolò Machiavelli likeness.

The toolchain is `leanprover/lean4:v4.36.0`. Core Lean only. `lake build` checks the library, including the `#print axioms` commands in `Machiavelli/Axioms.lean`. The printout is [AXIOMS.md](AXIOMS.md).
