'use strict';
// v14_9.js -- Luraph 14.9 profile. Version-specific configuration consumed by the
// shared core; incompatible version logic never merges into one module.
module.exports = {
  id: 'v14_9',
  label: 'Luraph 14.9',
  family: 'v14',
  headerVersions: ['14.9'],
  dispatch: {
    whileTrue: true,
    repeatFalse: true,
  repeatDispatchers: true,
  outerVenv: true,
  protoArgIndex: 0,
  allocTraps: true,      // invalid table.create/buffer.create fingerprint traps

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
    allocTraps: true,
  },
  vmModel: {
    opcodeTable: 'runtime-recovered',
    stateKeyFields: ['mode', 'pc', 'kstack', 'jregs', 'overlay', 'packs', 'carries'],
  },
};
