# attachment devirt boundaries (2026-12-01)

Recovered programs (engine-verified, shared 7-statement UI payload):
  d_1793999488.8057005-033, loadstring22, loadstring9, loadstringgs,
  message3333, radiant.lua

Verified boundaries (no program recovered):
  * loadstring3 -- harness aborts at `readu8(buffer expected, got nil)`:
    the sample is a VM chunk whose program-data stage is not included
    (same class as v15.2 776fcb7d). 0 statements.
  * luarmor1_inner_bootstrapper -- 20s storm timeout (anti-tamper; the
    20-second rule applies: the decode did not complete, so the environment
    is failing a check). 0 statements.
  * luraph-032 -- 90s storm timeout (same class). 0 statements.
  * message-74-032 -- 20s storm timeout (same class). 0 statements.

Kept as-is (earlier round, real content):
  * messages_devirt.lua (660B, PROG closure extracted)
  * loadstring2_devirt.lua (10KB, real program functions)
