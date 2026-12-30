// Transition numbers are relative to their state (the first one is 0); WeiDU
// silently ignores the ones out of range.

ADD_TRANS_ACTION DAMBERE
BEGIN 13 END
BEGIN 0 END
~ReputationInc(1)~

ADD_TRANS_ACTION DARUNDEL
BEGIN 48 END
BEGIN 2 END
~ReputationInc(1)~

ADD_TRANS_ACTION DARUNDEL
BEGIN 70 END
BEGIN 1 END
~ReputationInc(1)~

// This greeting comes back at every conversation: the reputation is given only
// once, by scripts/iwdrep.baf
ADD_TRANS_ACTION DCALLIAN
BEGIN 9 END
BEGIN END
~SetGlobal("C0_Egenia_Thanked","GLOBAL",1)~

// same reward, depending on whether the party has already met Calliana
ADD_TRANS_ACTION DCALLIAN
BEGIN 11 12 END
BEGIN 0 END
~ReputationInc(1)~

ADD_TRANS_ACTION DCONLAN
BEGIN 17 END
BEGIN END
~ReputationInc(1)~

ADD_TRANS_ACTION DDAVIN
BEGIN 24 END
BEGIN 0 END
~ReputationInc(1)~

ADD_TRANS_ACTION DEMMRCH
BEGIN 35 END
BEGIN 0 END
~ReputationInc(1)~

ADD_TRANS_ACTION DGARETH
BEGIN 23 END
BEGIN 0 END
~ReputationInc(1)~

ADD_TRANS_ACTION DMIREK
BEGIN 9 END
BEGIN 0 END
~ReputationInc(1)~
