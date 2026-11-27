#!/usr/bin/env python3
"""Live-list Luraph/<ver> on GitHub (authenticated) and compare with local inventory.
Usage: python3 v152_livecheck.py v15.2 [vX.Y ...]
Token from repo .env (GITHUB_TOKEN). Never printed."""
import json, os, sys, urllib.request

REPO = '/home/z/my-project/Charlie-Deobfuscation'

def get_token():
    for p in [os.path.join(REPO, '.env'), '/home/z/my-project/.env']:
        if os.path.exists(p):
            for line in open(p).read().splitlines():
                if line.startswith('GITHUB_TOKEN='):
                    return line.split('=', 1)[1].strip()
                if line.startswith('TOKEN='):
                    return line.split('=', 1)[1].strip()
    raise SystemExit('no token')

def api(url):
    req = urllib.request.Request(url, headers={
        'Authorization': f'Bearer {get_token()}',
        'Accept': 'application/vnd.github+json',
        'User-Agent': 'deob-bot'})
    return json.load(urllib.request.urlopen(req, timeout=30))

def list_dir(sub):
    names, page = [], 1
    while True:
        d = api(f'https://api.github.com/repos/terrorlua/obfuscator-samples/contents/{sub}?per_page=100&page={page}')
        if isinstance(d, dict):
            raise SystemExit(f'API error: {d.get("message")}')
        files = [(x['name'], x['size']) for x in d if x['type'] == 'file']
        names += files
        if len(d) < 100:
            break
        page += 1
    return names

for ver in sys.argv[1:]:
    sub = f'Luraph/{ver}'
    live = list_dir(sub)
    lua = [(n, s) for n, s in live if n.endswith('.lua')]
    print(f'== {sub}: {len(live)} entries, {len(lua)} .lua files ==')
    for n, s in sorted(lua):
        print(f'   {n} {s}')
    # compare to local inventory
    ldir = os.path.join(REPO, f'samples/{ver.replace(".", "_")}')
    if os.path.isdir(ldir):
        inv = os.path.join(ldir, '_inventory.json')
        if os.path.exists(inv):
            loc = {x['name']: x['size'] for x in json.load(open(inv))}
            liv = {n: s for n, s in lua}
            missing = sorted(set(liv) - set(loc))
            extra = sorted(set(loc) - set(liv))
            sizediff = [n for n in set(liv) & set(loc) if liv[n] != loc[n]]
            print(f'   local inventory: {len(loc)} files; missing={missing} extra={extra} sizediff={sizediff}')
        else:
            print('   local: no inventory')
    else:
        print('   local: no samples dir for this version')
