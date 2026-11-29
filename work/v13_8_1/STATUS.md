# v13.8.1 round status (session pick, opened 2026-11-29)

Corpus: 11 samples fetched sha-verified (samples/v13_8_1/_inventory.json).
Generation: v13 = VM-based, CLOSURE+TABLE format (different from v14/v15):
  * bytecode: IQ("...") encrypted payloads -> U4 decoder (memoized __index,
    5-char groups -> base-85 int -> string.pack(">I4") 4-byte words);
    5000+ words logged before the honest stop (strprobe artifacts).
  * loader (tail): builds PROTO records Gg={Z4,{}} + instruction arrays
    (y4)[q4]; entry proto k4=y4[L4()]; returns to the runner.
  * interpreter: i4=function(y4,P4) at col 90616 (116d612 sample):
    instructions = TABLES (Xg[5]=opcode, Xg[4]/Xg[6]/Xg[7]=operands),
    register file hg (= _4(k4) clone + args), pc R4, interval-tree
    dispatch on cg=Xg[5] (thresholds 45/22/33/39/42/40/41...).
  * helper table: {K=math.min,V=table.insert,X=bit32.bxor,z=string.match,
    i=bit32.rshift,T=bit32.rrotate,p=bit32.lshift,o=math.floor,
    s=math.round,f=bit32...} bound at the runner's final call.

Anti-tamper: loadstring wrap WHIRLPOOLS (560s, zero output); the RAW run
decodes <1s and stops honestly at the program's first `wait` (task nil).
All probing = SOURCE EDITS (the strprobe pattern), never wraps.

NEXT (next session): probe i4's loop head (__PB(R4, cg, ...)) + register
snapshot (hg) + post-stop dump of the instruction tables (they are
pre-parsed -- readable operands, no lazy-decode proxies expected); build
the SEM map from i4's arm texts; lift with v152_fb_lift (add SEM/OPKEYS
for v13.8.1); strict rules + manual read; 3-3-3 batches over the 11
samples. The same round then repeats for v13.8 / v13.7 (2 samples each)
if their VMs share the format.
