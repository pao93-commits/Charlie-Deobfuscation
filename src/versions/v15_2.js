'use strict';
// v15_2.js -- Luraph 15.2 profile. Version-specific configuration consumed by the
// shared core; incompatible version logic never merges into one module.
module.exports = {
  id: 'v15_2',
  label: 'Luraph 15.2',
  family: 'v15',
  headerVersions: ['15.2'],
  dispatch: {
    whileTrue: true,
    repeatFalse: true,
  // v15.2: newest profile; same family shape, treated as v15.1 superset with
  // relaxed dispatcher discovery until corpus samples are available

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
