-- CalcioM Dribbling 0.2 for SP Football Life 2027 (27.1.2) and Sider 7.4.1
-- Pace, acceleration, close control and feints follow the real attributes, the same for both teams, never better than in the original.
-- Settings: CalcioM_Dribbling.ini next to this file. Only memory is changed, the exe stays untouched.
-- Before anything is written, every address is compared with the expected bytes. If one differs, the module stays off and says so in sider.log.
local ffi = ffi
local m = { version = "0.2" }
if jit and jit.off then jit.off(true, true) end              -- Sider's Lua compiler crashed once in the button code: this file runs without it, a few microseconds per frame
local TAG, CODE_AB = "CalcioM_Dribbling: ", 0x1000

local CODE = table.concat {
    "f0ff0521f0ffff833d02f0ffff007426833dfdefffff00741df30f1005ff010000f30f5cc1f30f5905f7010000f30f5d05f3010000c3f30f59c9f30f",
    "59c8f30f5cc1c3660f1f44000066662e0f1f84000000000066662e0f1f84000000000066662e0f1f84000000000066662e0f1f84000000000066662e",
    "0f1f840000000000f0ff05a5efffff833d82efffff007426833d81efffff00741df30f100d7f010000f30f5ccef30f590d7f010000f30f580d7b0100",
    "00c3f30f59f6f30f59357a010000f30f5ccec3669066662e0f1f84000000000066662e0f1f84000000000066662e0f1f84000000000066662e0f1f84",
    "000000000066662e0f1f840000000000f0ff052defffff833d02efffff007432833d09efffff007429f30f100d13010000f30f59cef30f5c0d0b0100",
    "00f30f59f6f30f5c35e7000000f30f59f1f30f59c6c3f30f59f6f30f59f0f30f5cc6c30f1f44000066662e0f1f84000000000066662e0f1f84000000",
    "000066662e0f1f84000000000066662e0f1f840000000000f0ff05a9eeffff833d82eeffff00740f833d85eeffff007406ff256900000083f8037406",
    "ff256e000000ff25600000000f1f0066662e0f1f84000000000066662e0f1f84000000000066662e0f1f84000000000066662e0f1f84000000000066",
    "662e0f1f84000000000066662e0f1f84000000000066662e0f1f840000000000eb3e660f1f44000087b592400100000084b5924001000000f8b49240",
    "010000000000803fb81e853e9a99193e6666663f0000e03fcdcc4c3f6666e63f9a99193e4881ece800000048b800548b400100000048899c24a80000",
    "004889cb4889b424b00000004889d60f29b424800000000f29bc2490000000ffd04189c185c00f85cf0500004c8b15e5edffff4889bc24b800000048",
    "89ac24c00000004d85d2741341c70201000000f04183420401f04183420c0148b8c83d6f43010000004c8b184d85db0f84d7050000498bbb70020000",
    "498b6b40488b4e088b0532edffff85c00f849a050000448b0537edffff4585c00f848a0500004885ff0f84310500004885ed0f84280500008b76244c",
    "89bc24e00000004189f74885c90f84b105000083fe150f87a805000083bf6c110000010f859b05000080bf3f130000000f858e05000044894c242845",
    "31c0ba0800000048b8f0f4a540010000004c8954242048894c24304c895c2438ffd04c8b542420448b4c242884c00f84540500004c8b5c24388305b0",
    "ecffff0131f648899c24f00000004c895c24204c89b424d80000004c8b7424304c89a424c80000004d89d44c89ac24d00000004589cdbb0c00000041",
    "89f089da4c89f148b8f0f4a54001000000ffd084c00f850505000083c30183fb1075dc83c60383fe1875cf4489fa4c89642430488b4c24204489fe44",
    "8bb7981100008844243848b8108aa4400100000044896c2428488b9c24f0000000ffd04c8b5c24204889e94589f54889c74989c4438d04bf8d04c5f8",
    "2500004d8b3c0348b80078a540010000004c897c2440ffd04885ff448b4c24284c8b5424300f94c14885c00f94c208d10f85420400004d85ff0f8439",
    "04000089f1488d3d80ebffff4c8b5c2420440fb6442438443bb48f80000000488d712073128b34b74429f681fec70000000f8605040000f30f104004",
    "0f2f05c10500000f87f3030000f30f1000f30f104808f3410f5c84245c050000f3410f5c8c2464050000f30f59c0f30f59c9f30f58c10f2f058f0500",
    "000f87bd030000b8a38b2eba480fafc148c1e823f7d883e0f58d700b448d78164439fe0f8d9b0300008d500c41be010000004c89542458f30f103549",
    "0500004139d7ba0b0000004488442463660fefff410f4cd644894c24644d89de498dac245c05000048c74424500000000048894c2468448d7c100b48",
    "899c24f000000089f34c89e648b8108aa4400100000089da4c89f1ffd04885c00f8406010000f30f10985c050000f30f5c9e5c050000f30f10906405",
    "0000f30f5c96640500000f28cbf30f59cb0f28c2f30f59c20f28e1f30f58e00f2fe60f83c8000000f30f102db00400000f2fec0f87b7000000f30f10",
    "8e54050000488d905c05000048894424284889e948b8f09e434001000000f30f1164244cf30f114c2420f30f11542430f30f115c2438ffd0f30f104c",
    "242048b8a0a0434001000000ffd00f2f05570400007761f30f102d510400000f2fe87754488b442428f30f10542430f30f10987c050000f30f5c9e7c",
    "050000f30f108874050000f30f5c8e74050000f30f594c2438f30f59d3f30f58ca0f2f0d1004000077124889442450f30f1074244c0f28f80f1f4000",
    "83c3014439fb0f85d4feffff4c8b542458440fb6442463448b4c2464488b9c24f0000000488b4c246848837c2450000f84eb010000488b7c2440660f",
    "efd2660fefc0830563e9ffff01440fb69f870000000fb6b788000000488b87b00000004101f3f3410f2ad3f30f5915910300000f28caf30f5c0d8a03",
    "0000f30f590d860300000f2fc17719f30f101d7d0300000f28c3f30fc2c1010f54d80f55c10f56c3488b7c2440660fefdbf30f58155f030000440fb6",
    "9f98000000f3410f2adba83f0f84c30100000f2fda660fefc9770cf30f100d3d030000f30f58c8a8010f84f2020000be0900000041bb0200000031d2",
    "c74424740b0000008954247c89742478a804740f4489d84183c301c7448474140000008b0563e8ffff660fefc0f30f1015f7020000f30f590deb0200",
    "0083c80189c6c1e60d31f089c6c1ee1131f089c6c1e60531f0890531e8ffffc1e808f30f2ac0f30f59c20f2fc10f825c010000418d4536488d3d06e8",
    "ffff4c8ba424c80000004c8bac24d000000089848f800000004c8bb424d8000000830524e8ffff014c8bbc24e00000000f1f8400000000004d85d274",
    "5341c7420801000000f041836a0c01488bbc24b8000000488bac24c00000000f28b424800000000f28bc24900000004489c8488b9c24a8000000488b",
    "b424b00000004881c4e8000000c366904531c94d85d275ad488bbc24b8000000488bac24c0000000ebb9660f1f44000031ff31ede92bfaffff0f1f80",
    "000000004c8ba424c80000004c8bac24d00000004c8bb424d80000000f1f8400000000004c8bbc24e0000000e953ffffff0f1f004d89e24589e985f6",
    "75c6830557e7ffff014c8ba424c80000004531c94c8bac24d00000004c8bb424d80000004c8bbc24e0000000e917ffffff0f2fda0f86190100008b05",
    "e4e6ffff83c80189c2c1e20d31d089c2c1ea1131d089c2c1e20531d08905c6e6ffffe9a4feffff8b05bbe6ffff660fefc0660fefc9488d3da0e6ffff",
    "f3410f2acb458d5d5183c80189c6c1e60d31f089c6c1ee1131f089c6c1e60531f0890585e6ffffc1e808f30f2ac044899c8f800000008305a3e6ffff",
    "01f30f59c2f30f59c1f30f2cc089c08b44847483f80b740e4531c983f809410f95c14183c101f3410f10842454050000488d3d2de6ffff4283448f4c",
    "01f30f114324f30f1005ca000000c7434c000000000f2fc7894338c74340ff00000077610f2f3db100000077074589e84183e0014488433c41b95c00",
    "00004c8ba424c80000004c8bac24d00000004c8bb424d80000004c8bbc24e0000000e9f5fdffff660fefc931c041bb0100000048c74424740b000000",
    "f30f58c88944247ce946fdffff41b801000000eba731f641bb01000000e90cfdffff6690000010419a99193fcdcc4c40cdcc4c3f00009642000096c2",
    "a69b44bc0000003f000094420000803d0000803f0000c0409a99193e3333733f00008033000040c000004040",
}
local function hex(s) return (s:gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end)) end
CODE = hex(CODE)

local STELLEN = {
    { 0x1406F9B3B, "f30f59c9f30f59c8f30f5cc1", 0x1000, ("\144"):rep(7) },
    { 0x1406EAC5E, "f30f59f6f30f5935369ced01f30f5cce", 0x1080, ("\144"):rep(11) },
    { 0x1407B4671, "f30f59f6f30f59f0f30f5cc6", 0x1100, ("\144"):rep(7) },
    { 0x14092B4EF, "83f8030f848c000000", 0x1180, ("\144"):rep(4), "\233" },
    { 0x14260DD50, 0x1408B5400, 0x1200 },
}
local PRUEFEN = {
    { 0x1408B5400, "4053555641564881ecc80000004c8bf2" },
    { 0x1408B5845, "f30f1146248d425c" },
    { 0x1408B18A7, "418b5e4033d2410fb67e3c418b7638" },
    { 0x14094F37E, "807b48007c09c6874808000001" },
    { 0x140A5F4F0, "40534883ec208bda4183f8647c0832c0" },
    { 0x14092B584, "418bde" },
    { 0x1406F9B24, "f30f1005" },
    { 0x140A57800, "33d2e969570100" },
    { 0x140A48A10, "83fa1a73124863c24805bf00" },
    { 0x140A489F8, "4805f3000000488d0480488b04c1" },
    { 0x140439EF0, "4883ec28f30f104a08f30f1059080f2ecb" },
    { 0x14043A0A0, "f30f1015e4e415020f57db0f2fd87606" },
}
local SCHALTER = { enabled = 0x10, pace = 0x14, acceleration = 0x18, true_form = 0x1c, close_control = 0x20, lt_feints = 0x24 }

local block, ini, stand, naechste, naechster_log, zuletzt = nil, nil, "off", 0, 0, ""

local function einstellen()
    local t, f = {}, io.open(ini, "r")
    if f then
        for z in f:lines() do
            local k, v = z:match("^%s*([%w_]+)%s*=%s*([%d%.]+)")
            if k then t[k] = tonumber(v) end
        end
        f:close()
    end
    for k, o in pairs(SCHALTER) do ffi.cast("int32_t*", block + o)[0] = (t[k] or (k == "enabled" and 1 or 0)) == 0 and 0 or 1 end
    return f ~= nil
end

local function zeiger(a) local s = memory.read(a, 8) return memory.unpack("u32", s:sub(1, 4)) + memory.unpack("u32", s:sub(5, 8)) * 4294967296 end
local function original(s)
    if type(s[2]) == "number" then return zeiger(s[1]) == s[2] end
    return memory.read(s[1], #s[2] / 2) == hex(s[2])
end
local function eigener_block(s)
    local ziel
    if type(s[2]) == "number" then ziel = zeiger(s[1])
    elseif memory.read(s[1], 1) ~= (s[5] or "\232") then return nil
    else ziel = s[1] + 5 + memory.unpack("i32", memory.read(s[1] + 1, 4)) end
    if ziel < 0x10000 or ziel >= 0x140000000 then return nil end
    local ab = s[3] - CODE_AB
    if memory.read(ziel, 0x20) == CODE:sub(ab + 1, ab + 0x20) then return ziel - s[3] end
end

local function speicher_nahe()
    if not ffi.__CalcioM_Dribbling then
        ffi.cdef [[ void* CalcioM_Dribbling_VirtualAlloc(void*, size_t, uint32_t, uint32_t) __asm__("VirtualAlloc"); ]]
        ffi.__CalcioM_Dribbling = true
    end
    for a = 0x13d000000, 0xc8000000, -0x100000 do
        local p = ffi.C.CalcioM_Dribbling_VirtualAlloc(ffi.cast("void*", a), CODE_AB + #CODE, 0x3000, 0x40)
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
    if da then return "only some of the hooks are redirected" end
    for _, p in ipairs(PRUEFEN) do
        if memory.read(p[1], #p[2] / 2) ~= hex(p[2]) then return string.format("0x%x differs from what was expected", p[1]) end
    end
    local b = speicher_nahe()
    if not b then return "no memory within reach of the exe" end
    ffi.copy(ffi.cast("void*", b + CODE_AB), CODE, #CODE)
    ffi.copy(ffi.cast("void*", b), "CDRIBBL\0" .. memory.pack("u32", 1) .. memory.pack("u32", os.time() % 0x7fffffff + 1), 16)
    block = b
    einstellen()
    for _, s in ipairs(STELLEN) do
        if type(s[2]) == "number" then memory.write(s[1], memory.pack("u32", (b + s[3]) % 4294967296) .. memory.pack("u32", math.floor((b + s[3]) / 4294967296)))
        else memory.write(s[1], (s[5] or "\232") .. memory.pack("i32", b + s[3] - (s[1] + 5)) .. (s[4] or "")) end
    end
    return nil, "installed"
end

local function u(off) return tonumber(ffi.cast("uint32_t*", block + off)[0]) end
local function an(o) return u(o) == 1 and "on" or "off" end
local function zahlen()
    return string.format("pace %s %d  acceleration %s %d  true form %s %d  close control %s %d (times calculated) | LT feints %s: asked %d  opponent attacks %d  feint %d (simple %d, with skill %d and %d)  left out %d  pass or shot came first %d",
        an(0x14), u(0x28), an(0x18), u(0x2c), an(0x1c), u(0x30), an(0x20), u(0x34), an(0x24), u(0x38), u(0x3c), u(0x40), u(0x4c), u(0x50), u(0x54), u(0x44), u(0x48))
end

local kasten
local function flugschreiber(ordner)
    if not ffi.__CalcioM_Dribbling_kasten then ffi.__CalcioM_Dribbling_kasten = true; ffi.cdef [[
        void* CalcioM_Dribbling_Datei(const char*, uint32_t, uint32_t, void*, uint32_t, uint32_t, void*) __asm__("CreateFileA");
        void* CalcioM_Dribbling_Abbild(void*, void*, uint32_t, uint32_t, uint32_t, const char*) __asm__("CreateFileMappingA");
        void* CalcioM_Dribbling_Sicht(void*, uint32_t, uint32_t, uint32_t, size_t) __asm__("MapViewOfFile"); ]] end
    local C = ffi.C
    local d = C.CalcioM_Dribbling_Datei(ordner .. "modules\\CalcioM_Dribbling.kasten", 0xC0000000, 3, nil, 4, 0x80, nil)
    if d == nil or tonumber(ffi.cast("intptr_t", d)) == -1 then return end
    local a = C.CalcioM_Dribbling_Abbild(d, nil, 4, 0, 4096, nil)
    local s = a ~= nil and C.CalcioM_Dribbling_Sicht(a, 2, 0, 0, 4096) or nil
    if s == nil then return end
    kasten = ffi.cast("uint32_t*", s)
    if kasten[5] > 0 then
        log(string.format("%slast run: %s, active hook %d, finished hook %d, calls %d, frames %d, last frame %s", TAG,
            kasten[3] > 0 and "ended while our code was running (only a hint if the game crashed)" or "not inside our code", kasten[0], kasten[2], kasten[1], kasten[4], os.date("%Y-%m-%d %H:%M:%S", kasten[5])))
    end
    ffi.fill(s, 4096)
    ffi.cast("void**", block + 0x70)[0] = s
end
local function puls() if kasten then kasten[4] = kasten[4] + 1; kasten[5] = os.time() end end
function m.display_frame()
    puls()
    if os.time() < naechster_log then return end
    naechster_log = os.time() + 60
    local z = zahlen()
    if z ~= zuletzt then log(TAG .. z); zuletzt = z end
end

function m.overlay_on()
    local kopf = "CalcioM Dribbling " .. m.version
    if not block then return kopf .. "   OFF: " .. stand end
    if os.time() >= naechste then naechste = os.time() + 3; einstellen() end
    if u(0x10) == 0 then return kopf .. "   OFF (enabled = 0)" end
    return kopf .. "   AN\n" .. (zahlen():gsub(" | ", "\n"))
end

function m.init(ctx)
    if not ffi then log(TAG .. "NOTHING written: ffi is missing (set luajit.ext.enabled = 1 in sider.ini)") return end
    ini = ctx.sider_dir .. "modules\\CalcioM_Dribbling.ini"
    local fehler, ok = einbauen()
    stand = fehler or ok
    if fehler then log(TAG .. "NOTHING written: " .. fehler)
    else
        log(string.format("%s%s, block 0x%x, ini %s", TAG, ok, block, einstellen() and "read" or "missing, using defaults"))
        flugschreiber(ctx.sider_dir)
        ctx.register("display_frame", m.display_frame)
    end
    ctx.register("overlay_on", m.overlay_on)
end

return m
