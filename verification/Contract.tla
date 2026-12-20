---- MODULE Contract ----
\* sync: eaa0a5d21644e07a27a7ad97298c9a6c7695a8d6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@eaa0a5d
\* anchor accepted: verification/model.k:5@eaa0a5d
\* anchor post: verification/model.k:5@eaa0a5d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {17,18,19,21,22,23,25,26,27}
Observed == {17,18,19,21,22,23,25,26,27}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@eaa0a5d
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
