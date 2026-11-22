#!/bin/sh
# verify_manual.sh -- run each delivered output under bin/luau with a stub env
# and capture behavior. The compile gate already proves syntax; this proves
# observable behavior (prints, gates, errors) for the record.
cd /home/z/my-project
R=./luau-src/build-ours/luau
mkdir -p /tmp/manual

for f in download/*.luau; do
    b=$(basename "$f" .luau)
    out=/tmp/manual/$b.log
    echo "=== $b ===" > "$out"
    # try plain run first (2s cap), record first lines
    timeout 8 "$R" "$f" >> "$out" 2>&1
    echo "--- exit=$?" >> "$out"
done
# v150_son with its documented SCRIPT_KEY path
echo "=== decomp_v150_son (SCRIPT_KEY env) ===" > /tmp/manual/son_key.log
cat download/decomp_v150_son.luau > /tmp/manual/son_env.luau
timeout 8 "$R" /tmp/manual/son_env.luau >> /tmp/manual/son_key.log 2>&1
echo "--- exit=$?" >> /tmp/manual/son_key.log

# d033 ESP payload under the roblox_env prelude (GetService stubs added)
cat > /tmp/manual/roblox_stub.luau <<'EOF'
-- manual-verification-only stubs on top of scripts/roblox_env.luau
local G = getfenv()
local services = {}
G.game = setmetatable({}, {
    __index = function(_, k)
        if k == "GetService" then
            return function(_, name)
                services[name] = services[name] or Instance.new("Folder")
                return services[name]
            end
        end
        return nil
    end,
})
G.gethui = nil
G.tick = function() return 0 end
G.CoreGui = Instance.new("Folder")
EOF
cat scripts/roblox_env.luau /tmp/manual/roblox_stub.luau download/decomp_d033_payload_closures.luau > /tmp/manual/d033_env.luau
echo "=== d033 payload under roblox stubs ===" > /tmp/manual/d033_env.log
timeout 8 "$R" /tmp/manual/d033_env.luau >> /tmp/manual/d033_env.log 2>&1
echo "--- exit=$?" >> /tmp/manual/d033_env.log

for l in /tmp/manual/*.log; do
    echo "----- $l"
    head -6 "$l"
done
