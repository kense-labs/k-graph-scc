---- MODULE Contract ----
\* sync: 368a742af49377596138e3fb60f276f5c3c25746
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@368a742
\* anchor accepted: verification/model.k:5@368a742
\* anchor post: verification/model.k:5@368a742
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,10,12,14,16}
Observed == {2,4,6,8,10,12,14,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@368a742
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
