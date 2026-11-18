'use strict';
// v14_7.js -- Luraph 14.7 profile. Version-specific configuration consumed by the
// shared core; incompatible version logic never merges into one module.
module.exports = {
  id: 'v14_7',
  label: 'Luraph 14.7',
  family: 'v14',
  headerVersions: ['14.7'],
  dispatch: {
    whileTrue: true,
    repeatFalse: true,
  // v14.7: op fetch is parenthesized: local op=(ops[pc]);
  unwrapParens: true,
  outerVenv: true,       // outer-initializer closures captured as __venvN
  protoArgIndex: 0,      // maker param 0 can be the proto itself (function(V,h))

  },
  makers: {
    dispatchLocal: true,
    curried3: false,
    maxCaptures: 8192,
  },
  constants: {
    lazyTables: true,
    forceRounds: true,
    liveFetch: true,
  },
  antiTamper: {
    skipRerun: true,
    unscramble: true,
    allocTraps: false,
  },
  vmModel: {
    opcodeTable: 'runtime-recovered',
    stateKeyFields: ['mode', 'pc', 'kstack', 'jregs', 'overlay', 'packs', 'carries'],
  },
};
