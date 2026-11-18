'use strict';
// v15_1.js -- Luraph v15.1 profile.
//
// v15.1 (validated on real corpus samples): loader VM object
// `return setmetatable({[n]=<lib fn>, G=..., a="..."}, {}):u()(...)`;
// the entry `u` arithmetically decompresses the actual VM implementation
// from an embedded buffer and `loadstring`s it as a >=4KB chunk. Protos are
// decoded inside that chunk's VM. Dispatchers appear both in the main source
// (loader state machine) and in the chunk (while/repeat forms).
module.exports = {
  id: 'v15_1',
  label: 'Luraph v15.1',
  family: 'v15',
  headerVersions: ['15.1'],

  // Structural dispatch forms recognized by instrument.js (AST predicates)
  dispatch: {
    whileTrue: true,        // `while true do ... end`
    repeatFalse: true,      // `repeat ... until false`
    repeatTrue: true,       // `repeat ... until true` (1-shot decode loops, harmless to patch)
  },

  // Entry-hook key: which parameter of a VM closure identifies it.
  // v15.1 VM closures are (P,F,s): P = vm obj / proto / frame depending on layer.
  entryParamIndex: 0,

  // Closure maker discovery (structural):
  makers: {
    // (P,F,s) closures containing dispatch loops double as proto holders
    dispatchLocal: true,
    // nested (curried) maker chains
    curried3: true,
    maxCaptures: 64,
  },

  // Encrypted string / function handling strategy: lazy tables behind __index
  // decoder metamethods, decoded via the sandbox oracle (v:/c: requests).
  constants: {
    lazyTables: true,
    forceRounds: true,
    liveFetch: true,
  },

  antiTamper: {
    // trap handling strategy for this version
    skipRerun: true,
    unscramble: true,
    allocTraps: false,
  },

  vmModel: {
    // handler set is randomized per build: semantics recovered by re-execution
    opcodeTable: 'runtime-recovered',
    stateKeyFields: ['mode', 'pc', 'kstack', 'jregs', 'overlay', 'packs', 'carries'],
  },
};
