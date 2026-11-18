'use strict';
// v14_8.js -- Luraph 14.8 profile. Version-specific configuration consumed by the
// shared core; incompatible version logic never merges into one module.
module.exports = {
  id: 'v14_8',
  label: 'Luraph 14.8',
  family: 'v14',
  headerVersions: ['14.8'],
  dispatch: {
    whileTrue: true,
    repeatFalse: true,
  repeatDispatchers: true,
  outerVenv: true,
  protoArgIndex: 0,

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
