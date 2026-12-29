-- CalcioM Fluid Motion: softer transitions between running and standing motions without the ball (memory only, the exe stays unchanged).
-- Settings: CalcioM_FluidMotion.ini next to this file.
local ffi = ffi
local m = { version = "0.2" }
if jit and jit.off then jit.off(true, true) end              -- Siders Lua-Uebersetzer ist einmal abgestuerzt: diese Datei laeuft ohne ihn
local TAG, CODE_AB = "CalcioM_FluidMotion: ", 0x1000

-- CODE_ANFANG
local CODE = table.concat {
    "4883ec684889742450488b3528f0ffff48895c24484c89c348897c245831ff0f297424304885f6740c8b3ec706010000008346040148a1c83d6f4301",
    "000000f30f1073084885c00f84930000004c8b8070020000488b8080010000448b15aeefffff4585d274294d85c074244885c0741f4183b86c110000",
    "01751549b808355e42010000004c398338cfffff746266900f28c68b842490000000f30f1143084989d88944242048b8c061af4101000000ffd0f30f",
    "1173084885f67409c7460801000000893e0f28742430488b5c2448488b742450488b7c24584883c468c366908b052aefffffeba80f1f840000000000",
    "448b43d0440fbe93d8e8ffff4181f824110000778b4183fa1577854589c34c897424604183e0074c8d35e2eeffff41c1eb038305f7eeffff01470fb6",
    "5c1e40450fa3c30f839f000000660fefc00f2ff00f86aa000000f30f1005ceeeffff0f2fc60f8699000000448b05b6eeffff4585c075384c8d98e00a",
    "0000660f1f440000440fb6004181e0fd000000751580780d00750f448b40204183f815776d4539c274684883c0744939c375d5830582eeffff014c8b",
    "742460f30f113581eefffff30f100565eefffff30f5cc6f30f590555eefffff30f58c6f30f110565eeffffe9bffeffff0f1f400083054deeffff014c",
    "8b742460e9a7feffff0f1f80000000004c8b742460e996feffff830527eeffff014c8b742460e985feffff",
}
-- CODE_ENDE
local function hex(s) return (s:gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end)) end
CODE = hex(CODE)

local STELLEN = { { 0x1406E6268, "e853ff4001f30f108d58370000", 0x1000 } }      -- hands motion and blend time to the engine
local PRUEFEN = {
    { 0x141AF61C0, "488bc455535657415441554156" },
    { 0x1406F0FDF, "f30f1186883b0000f3440f118e543b000089ae503b0000" }, -- blend time, start, motion number
    { 0x1406F1087, "4c8d0502d5e2024d8b04e8" },               -- table of motion names
    { 0x1406E624F, "4c8d85803b0000488d95483b0000" },         -- what the call gets
}
local NAMEN, ANZAHL = 0x14351E590, 4389
local LAUFEN = {}
for w in ("run runslant side near walk walkback walkside walkparallel walkslant walkbackslant back backslant backstep parallel jockey idle step"):gmatch("%a+") do LAUFEN[w] = true end
local STUFEN = { 0.25, 0.5, 0.8 }

local block, ini, stand, stufe, laufen, naechste, naechster_log, zuletzt = nil, nil, "off", 2, 0, 0, 0, ""

local function einstellen()
    local t, f = {}, io.open(ini, "r")
    if f then
        for z in f:lines() do
            local k, v = z:match("^%s*([%w_]+)%s*=%s*([%d%.]+)")
            if k then t[k] = tonumber(v) end
        end
        f:close()
    end
    stufe = STUFEN[t.level] and t.level or 2
    ffi.cast("float*", block + 0x18)[0] = STUFEN[stufe]
    ffi.cast("float*", block + 0x1c)[0] = 0.3
    ffi.cast("int32_t*", block + 0x10)[0] = t.enabled == 0 and 0 or 1
    ffi.cast("int32_t*", block + 0x14)[0] = t.controlled_player == 1 and 1 or 0
    return f ~= nil
end

-- one bit per motion: running or standing without the ball?
local function namen(b)
    local bits, tab = ffi.cast("uint8_t*", b + 0x40), memory.read(NAMEN, ANZAHL * 8)
    for i = 0, ANZAHL - 1 do
        local p = memory.unpack("u32", tab:sub(i * 8 + 1, i * 8 + 4)) + memory.unpack("u32", tab:sub(i * 8 + 5, i * 8 + 8)) * 4294967296
        if p > 0x140000000 and p < 0x143700000 then
            local n = memory.read(p, 48):match("^[%w_]+") or ""
            if LAUFEN[n:match("^%a+")] and not n:find("jump") and not n:find("stagger") then
                local o = math.floor(i / 8); bits[o] = bits[o] + 2 ^ (i % 8); laufen = laufen + 1
            end
        end
    end
end

local function zeiger(a) local s = memory.read(a, 8) return memory.unpack("u32", s:sub(1, 4)) + memory.unpack("u32", s:sub(5, 8)) * 4294967296 end
local function original(s)
    if type(s[2]) == "number" then return zeiger(s[1]) == s[2] end
    return memory.read(s[1], #s[2] / 2) == hex(s[2])
end
-- Does the call already point into our code (Shift+R)? Then the address of the block.
local function eigener_block(s)
    local ziel
    if type(s[2]) == "number" then ziel = zeiger(s[1])
    else ziel = s[1] + 5 + memory.unpack("i32", memory.read(s[1] + 1, 4)) end
    if ziel < 0x10000 or ziel >= 0x140000000 then return nil end          -- der Block liegt immer unter der exe
    local ab = s[3] - CODE_AB
    if memory.read(ziel, 0x20) == CODE:sub(ab + 1, ab + 0x20) then return ziel - s[3] end
end

local function speicher_nahe()
    if not ffi.__CalcioM_FluidMotion then
        ffi.cdef [[ void* CalcioM_FluidMotion_VirtualAlloc(void*, size_t, uint32_t, uint32_t) __asm__("VirtualAlloc"); ]]
        ffi.__CalcioM_FluidMotion = true
    end
    for a = 0x13b000000, 0xc8000000, -0x100000 do            -- within call range of the exe
        local p = ffi.C.CalcioM_FluidMotion_VirtualAlloc(ffi.cast("void*", a), CODE_AB + #CODE, 0x3000, 0x40)
        if p ~= nil then return tonumber(ffi.cast("uint64_t", p)) end
    end
end

local function einbauen()
    local da, frei = nil, 0
    for _, s in ipairs(STELLEN) do
        if original(s) then frei = frei + 1
        else
            local b = eigener_block(s)
            if not b or (da and da ~= b) then return string.format("0x%x differs from what was expected", s[1]) end
            da = b
        end
    end
    if da and frei == 0 then block = da return nil, "reconnected" end
    if da then return "only some of the hooks are in place" end
    for _, p in ipairs(PRUEFEN) do
        if memory.read(p[1], #p[2] / 2) ~= hex(p[2]) then return string.format("0x%x differs from what was expected", p[1]) end
    end
    local b = speicher_nahe()
    if not b then return "no memory within reach of the exe" end
    ffi.copy(ffi.cast("void*", b + CODE_AB), CODE, #CODE)
    ffi.copy(ffi.cast("void*", b), "CFLUIDM\0" .. memory.pack("u32", 1) .. memory.pack("u32", os.time() % 0x7fffffff + 1), 16)
    block = b
    namen(b)
    einstellen()                                             -- values must be set before the hook is active
    for _, s in ipairs(STELLEN) do
        if type(s[2]) == "number" then memory.write(s[1], memory.pack("u32", (b + s[3]) % 4294967296) .. memory.pack("u32", math.floor((b + s[3]) / 4294967296)))
        else memory.write(s[1], "\232" .. memory.pack("i32", b + s[3] - (s[1] + 5)) .. (s[4] or "")) end
    end
    return nil, "installed"
end

local function u(off) return tonumber(ffi.cast("uint32_t*", block + off)[0]) end
local function f(off) return ffi.cast("float*", block + off)[0] end
local function zahlen()
    return string.format("motions started %d, softened %d (last %.2f -> %.2f s), controlled player left alone %d, ball contact and others left alone %d", u(0x20), u(0x24), f(0x30), f(0x34), u(0x28), u(0x2c))
end

local kasten
local function flugschreiber(ordner)
    if not ffi.__CalcioM_FluidMotion_kasten then ffi.__CalcioM_FluidMotion_kasten = true; ffi.cdef [[
        void* CalcioM_FluidMotion_Datei(const char*, uint32_t, uint32_t, void*, uint32_t, uint32_t, void*) __asm__("CreateFileA");
        void* CalcioM_FluidMotion_Abbild(void*, void*, uint32_t, uint32_t, uint32_t, const char*) __asm__("CreateFileMappingA");
        void* CalcioM_FluidMotion_Sicht(void*, uint32_t, uint32_t, uint32_t, size_t) __asm__("MapViewOfFile"); ]] end
    local C = ffi.C
    local d = C.CalcioM_FluidMotion_Datei(ordner .. "modules\\CalcioM_FluidMotion.kasten", 0xC0000000, 3, nil, 4, 0x80, nil)
    if d == nil or tonumber(ffi.cast("intptr_t", d)) == -1 then return end
    local a = C.CalcioM_FluidMotion_Abbild(d, nil, 4, 0, 4096, nil)
    local s = a ~= nil and C.CalcioM_FluidMotion_Sicht(a, 2, 0, 0, 4096) or nil
    if s == nil then return end
    kasten = ffi.cast("uint32_t*", s)
    if kasten[5] > 0 then
        log(string.format("%slast run: %s, active hook %d, finished hook %d, calls %d, frames %d, last frame %s", TAG,
            kasten[0] > 0 and "STOPPED INSIDE OUR CODE" or "not inside our code", kasten[0], kasten[2], kasten[1], kasten[4], os.date("%Y-%m-%d %H:%M:%S", kasten[5])))
    end
    ffi.fill(s, 4096)
    ffi.cast("void**", block + 0x38)[0] = s
end
local function puls() if kasten then kasten[4] = kasten[4] + 1; kasten[5] = os.time() end end
local function puls() if kasten then kasten[4] = kasten[4] + 1; kasten[5] = os.time() end end
function m.display_frame()
    puls()
    if os.time() < naechster_log then return end             -- once a minute, otherwise no file access during a match
    naechster_log = os.time() + 60
    local z = zahlen()
    if z ~= zuletzt then log(TAG .. z .. ", level " .. stufe); zuletzt = z end
end


function m.overlay_on()
    local kopf = "CalcioM Fluid Motion " .. m.version
    if not block then return kopf .. "   OFF: " .. stand end
    if os.time() >= naechste then naechste = os.time() + 3; einstellen() end
    if u(0x10) == 0 then return kopf .. "   OFF (enabled = 0)" end
    return string.format("%s   ON, level %d%s\nMotions started:   %d     softened %d     last %.2f -> %.2f s\nLeft alone:   ball contact and others %d     player you control %d",
        kopf, stufe, u(0x14) == 1 and "   (also the player you control)" or "", u(0x20), u(0x24), f(0x30), f(0x34), u(0x2c), u(0x28))
end

function m.init(ctx)
    if not ffi then log(TAG .. "NOTHING written: ffi is missing (set luajit.ext.enabled = 1 in sider.ini)") return end
    ini = ctx.sider_dir .. "modules\\CalcioM_FluidMotion.ini"
    local fehler, ok = einbauen()
    stand = fehler or ok
    if fehler then log(TAG .. "NOTHING written: " .. fehler)
    else
        log(string.format("%s%s, block 0x%x, %d motions without the ball, ini %s", TAG, ok, block, laufen, einstellen() and "read" or "missing, using defaults"))
        flugschreiber(ctx.sider_dir)
        ctx.register("display_frame", m.display_frame)
    end
    ctx.register("overlay_on", m.overlay_on)
end

return m
