'use strict';
// v15_0.js -- Luraph 15.0 profile. Version-specific configuration consumed by the
// shared core; incompatible version logic never merges into one module.
module.exports = {
  id: 'v15_0',
  label: 'Luraph 15.0',
  family: 'v15',
  headerVersions: ['15.0'],
  dispatch: {
    whileTrue: true,
    repeatFalse: true,
  // v15.0 shares the v15 family VM shape; chunked VM loader confirmed on corpus samples

  },
  makers: {
    dispatchLocal: true,
    curried3: true,
    maxCaptures: 64,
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
