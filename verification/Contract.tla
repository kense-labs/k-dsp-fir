---- MODULE Contract ----
\* sync: 3e4cb0929b80dbca6cc5a8a4cefe5abe0390ee60
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3e4cb09
\* anchor accepted: verification/model.k:5@3e4cb09
\* anchor post: verification/model.k:5@3e4cb09
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4}
Observed == {2,4}
PostOK == {1,2,3,4}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3e4cb09
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
