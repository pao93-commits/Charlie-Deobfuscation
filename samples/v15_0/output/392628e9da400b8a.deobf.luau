-- source: 392628e9da400b8a.lua
-- VERDICT: BROKEN -- the machine's interpreter is counterfeit (see
-- work/v150/392628e9_forensics.md + .json for the full evidence:
-- entry pW absent, 63.2% of in-body slot refs target nonexistent slots,
-- 7,118 reads of undefined globals, 14/14 decoy dispatch loops, upstream
-- file byte-identical). The trace below is the recorded boot attempt.
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: script error: Script:3: attempt to call missing method 'pW' of table
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/392628e9da400b8a.deobf.luau.harness.luau:5345
--   Script:3
--   /home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/392628e9da400b8a.deobf.luau.harness.luau:5350
--   
-- 0 statements recorded in 0.04s
-- non-standard globals touched: DTGCGO, YWGCGT, TROinI, wFDWor3, VRUinF, WXDOC, ZXCDBU, UBDMC, ForQXRinC, BorNWRinH, ESDIDO, EVDDFS, TFUHHOY, MDDIO, ASEEHP, PWUinD, DSHHCU, XQRDZN, CWIICP, BVRFUU, YODXJI, DXGIGS, ZorPTRinG, AVCDDU, ETECHO, GQQor, DLV15, ForMVQinF, WCZVor, QHYQ, uCBVor2, IFQIGQW, BorRSRinC, WVRF, ZorRXVinB, WYAJC, YKS54, VNTQUinI, UCYPCW, ESDHBU, VDOFDS, DKQ21, YRGDBQ, UUUinI, ZLW41, VRPTLZHP, CVEGBS, VUTinE, UWRHND, AGW49, AorNTSinH, EVCEDQ, RYEOD, EVEDGU, ELW29


