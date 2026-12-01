# v15.2 family-B devirt correction (2026-12-01)

The previous `*_devirt.lua` files here were **executed-prefix trace lifts**
(`step N pc=... op=...` listings), not programs. The samples in this
directory carry the same 7-statement UI payload as the rest of the v15.2
corpus (engine-verified on 5569e537):

```
Instance.new("Folder")
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Path2D = Instance.new("Path2D")
Frame.Parent = ScreenGui
Path2D.Parent = Frame
```

All 9 `*_devirt.lua` files are replaced by that program. The trace lifts
remain available in the sibling `_fbtrace.txt` / `_fbopdump.txt` evidence
files; they are VM execution traces, not devirtualized source.
