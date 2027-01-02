-- CalcioM Movement & Control 1.0.5: Dribbling 0.3, FluidMotion 0.4, PlayerSwitch 0.2 in one file. Each part works on its own: if one cannot start, the others go on.
-- Generated, change the parts instead.
local m = { version = "1.0.5" }
local TAG, INI = "CalcioM Movement & Control: ", "CalcioM_MovementControl.ini"
local parts, running = {}, nil        -- running = the part that is being started

-- The lines of one [section] of our ini, handed out like an open file. No own ini: as if it were missing.
local function section()
    local f, t, on = io.open(running.dir .. INI, "r"), {}, false
    if not f then return nil end
    for z in f:lines() do
        local name = z:match("^%s*%[([%w_]+)%]")
        if name then on = name == running.name elseif on then t[#t + 1] = z end
    end
    f:close()
    local i = 0
    return { lines = function() return function() i = i + 1; return t[i] end end, read = function() return table.concat(t, "\n") end, close = function() end }
end
local function register(event, f) running.on[event] = f end
-- One event for one part. Sider has no pcall: a part that did not come back last time had an error, it is left out from then on, the others go on.
local function call(p, event, ...)
    local f = p.on[event]
    if not f or p.broken then return end
    if p.busy[event] then p.broken = event; log(TAG .. p.name .. " stopped after an error in " .. event .. ", the other parts go on"); return end
    p.busy[event] = true
    local before = running; running = p
    local r = f(...)
    running = before; p.busy[event] = nil
    return r
end
local function active(line) return line:match("^%s*lua%.module%s*=%s*\"([^\"]+)\"") end
-- Values from the ini of the old single module, once. Your comments and lines stay, a line in the section remembers it.
local function take_over(dir)
    local f = io.open(dir .. INI, "r"); if not f then return end
    local all, name, done = {}, nil, {}
    for z in f:lines() do all[#all + 1] = z; name = z:match("^%s*%[([%w_]+)%]") or name; if name and z:find("; values taken over from", 1, true) then done[name] = true end end
    f:close()
    local new, changed = {}, {}
    for _, p in ipairs(parts) do
        local o = not done[p.name] and io.open(dir .. p.old .. ".ini", "r")
        if o then
            p.values, p.order = {}, {}
            for z in o:lines() do
                local k, v = z:match("^%s*([%w_]+)%s*=%s*([^;\r]*)")
                if k then if not p.values[k] then p.order[#p.order + 1] = k end; p.values[k] = v:match("^(.-)%s*$") end
            end
            o:close(); changed[#changed + 1] = p.name
        end
    end
    if #changed == 0 then return end
    local p
    local function rest() if p and p.values then for _, k in ipairs(p.order) do if p.values[k] then new[#new + 1] = k .. " = " .. p.values[k] end end end end
    for _, z in ipairs(all) do
        local s = z:match("^%s*%[([%w_]+)%]")
        if s then
            rest(); p = nil
            for _, x in ipairs(parts) do if x.name == s then p = x end end
            new[#new + 1] = z
            if p and p.values then new[#new + 1] = "; values taken over from " .. p.old .. ".ini" end
        else
            local a, k, b, v, c = z:match("^(%s*)([%w_]+)(%s*=%s*)([^;\r]*)(.*)$")
            if k and p and p.values and p.values[k] then
                local gap = v:match("%s*$"); z = a .. k .. b .. p.values[k] .. gap .. c; p.values[k] = nil
            end
            new[#new + 1] = z
        end
    end
    rest()
    local function put(datei, t) local w = io.open(dir .. datei, "w"); if not w then return false end; local ok = w:write(table.concat(t, "\n"), "\n"); w:close(); return ok end
    if put(INI .. ".before", all) and put(INI, new) then log(TAG .. "settings taken over from the old ini files: " .. table.concat(changed, ", "))
    else log(TAG .. "settings of the old ini files NOT taken over, " .. INI .. " cannot be written") end
end

-- ==================== Dribbling ====================
parts[#parts + 1] = { name = "Dribbling", old = "CalcioM_Dribbling", load = function()
-- CalcioM Dribbling 0.2 for SP Football Life 2027 (27.1.2) and Sider 7.4.1
-- Pace, acceleration, close control and feints follow the real attributes, the same for both teams, never better than in the original.
-- Settings: CalcioM_Dribbling.ini next to this file. Only memory is changed, the exe stays untouched.
-- Before anything is written, every address is compared with the expected bytes. If one differs, the module stays off and says so in sider.log.
local ffi = ffi
local m = { version = "0.3" }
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
    "662e0f1f84000000000066662e0f1f84000000000066662e0f1f840000000000e92b0100000f1f0087b592400100000084b5924001000000f8b49240",
    "010000000000803fb81e853e9a99193e6666663f0000e03fcdcc4c3f6666e63f9a99193e900f1f84000000000066662e0f1f84000000000066662e0f",
    "1f84000000000066662e0f1f84000000000066662e0f1f84000000000066662e0f1f84000000000050515241504151415241534881ec800000000f11",
    "4424300f114c24400f115424500f115c24604889f94889f24d89f84c8b8d98000000f3440f11442420e8ae080000440f28c00f104424300f104c2440",
    "0f105424500f105c24604881c480000000415b415a415941585a5958f3440f11470cc3669066662e0f1f8400000000004883ec38450fb6c90fb64424",
    "604889442420498b47084889442428e8900a00004883c438c366662e0f1f8400000000004881ece800000048b800548b400100000048899c24a80000",
    "004889cb4889b424b00000004889d60f29b424800000000f29bc2490000000ffd04189c185c00f85cf0500004c8b15f5ecffff4889bc24b800000048",
    "89ac24c00000004d85d2741341c70201000000f04183420401f04183420c0148b8c83d6f43010000004c8b184d85db0f84d7050000498bbb70020000",
    "498b6b40488b4e088b0542ecffff85c00f849a050000448b0547ecffff4585c00f848a0500004885ff0f84310500004885ed0f84280500008b76244c",
    "89bc24e00000004189f74885c90f84b105000083fe150f87a805000083bf6c110000010f859b05000080bf3f130000000f858e05000044894c242845",
    "31c0ba0800000048b8f0f4a540010000004c8954242048894c24304c895c2438ffd04c8b542420448b4c242884c00f84540500004c8b5c24388305c0",
    "ebffff0131f648899c24f00000004c895c24204c89b424d80000004c8b7424304c89a424c80000004d89d44c89ac24d00000004589cdbb0c00000041",
    "89f089da4c89f148b8f0f4a54001000000ffd084c00f850505000083c30183fb1075dc83c60383fe1875cf4489fa4c89642430488b4c24204489fe44",
    "8bb7981100008844243848b8108aa4400100000044896c2428488b9c24f0000000ffd04c8b5c24204889e94589f54889c74989c4438d04bf8d04c5f8",
    "2500004d8b3c0348b80078a540010000004c897c2440ffd04885ff448b4c24284c8b5424300f94c14885c00f94c208d10f85420400004d85ff0f8439",
    "04000089f1488d3d90eaffff4c8b5c2420440fb6442438443bb48f80000000488d712073128b34b74429f681fec70000000f8605040000f30f104004",
    "0f2f05ad0a00000f87f3030000f30f1000f30f104808f3410f5c84245c050000f3410f5c8c2464050000f30f59c0f30f59c9f30f58c10f2f057b0a00",
    "000f87bd030000b8a38b2eba480fafc148c1e823f7d883e0f58d700b448d78164439fe0f8d9b0300008d500c41be010000004c89542458f30f103535",
    "0a00004139d7ba0b0000004488442463660fefff410f4cd644894c24644d89de498dac245c05000048c74424500000000048894c2468448d7c100b48",
    "899c24f000000089f34c89e648b8108aa4400100000089da4c89f1ffd04885c00f8406010000f30f10985c050000f30f5c9e5c050000f30f10906405",
    "0000f30f5c96640500000f28cbf30f59cb0f28c2f30f59c20f28e1f30f58e00f2fe60f83c8000000f30f102d9c0900000f2fec0f87b7000000f30f10",
    "8e54050000488d905c05000048894424284889e948b8f09e434001000000f30f1164244cf30f114c2420f30f11542430f30f115c2438ffd0f30f104c",
    "242048b8a0a0434001000000ffd00f2f05430900007761f30f102d3d0900000f2fe87754488b442428f30f10542430f30f10987c050000f30f5c9e7c",
    "050000f30f108874050000f30f5c8e74050000f30f594c2438f30f59d3f30f58ca0f2f0dfc08000077124889442450f30f1074244c0f28f80f1f4000",
    "83c3014439fb0f85d4feffff4c8b542458440fb6442463448b4c2464488b9c24f0000000488b4c246848837c2450000f84eb010000488b7c2440660f",
    "efd2660fefc0830573e8ffff01440fb69f870000000fb6b788000000488b87b00000004101f3f3410f2ad3f30f59157d0800000f28caf30f5c0d7608",
    "0000f30f590d720800000f2fc17719f30f101d690800000f28c3f30fc2c1010f54d80f55c10f56c3488b7c2440660fefdbf30f58154b080000440fb6",
    "9f98000000f3410f2adba83f0f84c30100000f2fda660fefc9770cf30f100d29080000f30f58c8a8010f84f2020000be0900000041bb0200000031d2",
    "c74424740b0000008954247c89742478a804740f4489d84183c301c7448474140000008b0573e7ffff660fefc0f30f1015e3070000f30f590dd70700",
    "0083c80189c6c1e60d31f089c6c1ee1131f089c6c1e60531f0890541e7ffffc1e808f30f2ac0f30f59c20f2fc10f825c010000418d4536488d3d16e7",
    "ffff4c8ba424c80000004c8bac24d000000089848f800000004c8bb424d8000000830534e7ffff014c8bbc24e00000000f1f8400000000004d85d274",
    "5341c7420801000000f041836a0c01488bbc24b8000000488bac24c00000000f28b424800000000f28bc24900000004489c8488b9c24a8000000488b",
    "b424b00000004881c4e8000000c366904531c94d85d275ad488bbc24b8000000488bac24c0000000ebb9660f1f44000031ff31ede92bfaffff0f1f80",
    "000000004c8ba424c80000004c8bac24d00000004c8bb424d80000000f1f8400000000004c8bbc24e0000000e953ffffff0f1f004d89e24589e985f6",
    "75c6830567e6ffff014c8ba424c80000004531c94c8bac24d00000004c8bb424d80000004c8bbc24e0000000e917ffffff0f2fda0f86190100008b05",
    "f4e5ffff83c80189c2c1e20d31d089c2c1ea1131d089c2c1e20531d08905d6e5ffffe9a4feffff8b05cbe5ffff660fefc0660fefc9488d3db0e5ffff",
    "f3410f2acb458d5d5183c80189c6c1e60d31f089c6c1ee1131f089c6c1e60531f0890595e5ffffc1e808f30f2ac044899c8f800000008305b3e5ffff",
    "01f30f59c2f30f59c1f30f2cc089c08b44847483f80b740e4531c983f809410f95c14183c101f3410f10842454050000488d3d3de5ffff4283448f4c",
    "01f30f114324f30f1005b6050000c7434c000000000f2fc7894338c74340ff00000077610f2f3d9d05000077074589e84183e0014488433c41b95c00",
    "00004c8ba424c80000004c8bac24d00000004c8bb424d80000004c8bbc24e0000000e9f5fdffff660fefc931c041bb0100000048c74424740b000000",
    "f30f58c88944247ce946fdffff41b801000000eba731f641bb01000000e90cfdffff0f1f0066662e0f1f8400000000004883ec384c8b15f5e4ffff48",
    "89d04d85d20f849901000041c70202000000f04183420401498d520cf04183420c01448b1d6be4ffff4585db0f8452010000448b1d23e5ffff4585db",
    "0f84420100004180b8c4050000000f8434010000440fb6410b4180f80974094584c00f8520010000807908010f8716010000418039020f850c010000",
    "0fb6885f24000083e90583f9070f86f90000004c895424284889c1ba1700000048b860666e4001000000ffd0660fefc0660fefc94c8b542428f30f2a",
    "c00f28d0f30f5c1558040000f30f5e1554040000f30f5c05500400000f2fcaf30f5e05490400000f872b010000f30f101d130400000f28cb0f28e3f3",
    "0fc2ca010f54e10f55ca0f56ccf30f590d230400000f28d3f30fc2d0010f54da0f55d00f56d30f28c28b0585e3ffff85c0743e0f28e0f30f101dce03",
    "0000f30f106c2460f30f59e00f28d3f30f5cd8f30f5cd4f30f5915e1030000f30f59158d030000f30f59d3f30f5ceaf30f116c2460f30f1044246083",
    "05f2e3ffff01f30f5cc14d85d2741f498d520ceb0d0f1f8000000000f30f1044246041c7420802000000f0832a014883c438c3660f1f840000000000",
    "448b1de9e2ffff4585db74218b15a6e3ffff85d274174180b8c405000000740d0fb6510b84d2741880fa097413f30f104424604883c438c30f1f8400",
    "000000008079080177e74180390275e10fb6905f24000083ea0583fa070f8788feffffebcc0f1f80000000000f2fc8660fefc976080f28c1e9fcfeff",
    "fff30f101dd7020000e9d3feffff662e0f1f84000000000041544589cc5589d5574489c7564889ce534883ec60488b1da4e2ffff0f297424504885db",
    "0f84f6010000c70303000000f083430401488d430c4889442430f083430c0149bad0bb8440010000000fb69424b0000000450fb6c98954242089ea41",
    "ffd28b0df8e1ffff488b4424300f28c885c90f84840100008b15aae2ffff85d20f84760100008b8c24b00000004585e40f94c285c90f95c108ca0f85",
    "5c0100004883bc24b8000000000f844d0100004531c9f30f114c24304189f889ea4889f1c74424200000000048b8d0bb844001000000ffd0f30f104c",
    "24304189f94c8d44244c0f28f0c744244c0000000089ea4889f10f28e9f30f114c243c48b8705d854001000000f30f5ce8c744242000000000f30f11",
    "6c2430ffd0448b5668f30f10442430f30f104c243c4585d20f854e01000083ff020f8455010000f30f101579010000660fefdb0f2fc30f86a3000000",
    "f30f1025900100000f2fe00f8692000000f30f5c54244c0f2fc27607f30f5fd30f28c28305b6e1ffff01488b8c24b8000000ba1700000048b860666e",
    "4001000000f30f11442430ffd0660fefc9660fefd2f30f10442430f30f2ac8f30f5c0d31010000f30f5e0d2d0100000f2fd1772cf30f101d00010000",
    "0f28d30f28e3f30fc2d1010f54e20f55d10f56d4f30f5915d8000000f30f5cdaf30f59c30f28cef30f58c84885db740f488d430cc7430803000000f0",
    "8328010f287424504883c4600f28c15b5e5f5d415cc3660f1f4400000fb68424b0000000450fb6c98944242048b8d0bb844001000000ffd0448b0d1d",
    "e0ffff0f28c84585c974bc448b1dd6e0ffff4585db74b0448b8424b00000004585e40f94c04585c00f95c208d075984883bc24b8000000000f8531fe",
    "ffffeb87f30f101558000000e9b6feffff0f1f00f30f101564000000e9a6feffff0f1f00000010419a99193fcdcc4c40cdcc4c3f00009642000096c2",
    "a69b44bc0000003f000094420000803d0000803f0000c0409a99193e3333733f00008033000040c00000404000008c420000a0410000204200007042",
    "cdcc8c3ecdcc4c3e00000040",
}
local function hex(s) return (s:gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end)) end
CODE = hex(CODE)

local STELLEN = {
    { 0x1406F9B3B, "f30f59c9f30f59c8f30f5cc1", 0x1000, ("\144"):rep(7) },
    { 0x1406EAC5E, "f30f59f6f30f5935369ced01f30f5cce", 0x1080, ("\144"):rep(11) },
    { 0x1407B4671, "f30f59f6f30f59f0f30f5cc6", 0x1100, ("\144"):rep(7) },
    { 0x14092B4EF, "83f8030f848c000000", 0x1180, ("\144"):rep(4), "\233" },
    { 0x1407BD2AB, "f3440f11470c", 0x1280, "\144" },
    { 0x14086275D, "e86e94feff", 0x1300 },
    { 0x14260DD50, 0x1408B5400, 0x1200 },
}
local PRUEFEN = {
    { 0x14084BBD0, "488bc44889580848896810" },
    { 0x140855D70, "48895c240848896c24104889742418" },
    { 0x14085E5E8, "0fb68bc4050000" },
    { 0x1409F1FC4, "410fb6867e1900008887c4050000" },
    { 0x1406E6660, "48895c2408574883ec200fbe995824" },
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
local SCHALTER = { enabled = 0x10, pace = 0x14, acceleration = 0x18, true_form = 0x1c, close_control = 0x20, lt_feints = 0x24, short_burst_touch = 0xd8 }

local block, ini, stand, naechste, naechster_log, zuletzt = nil, nil, "off", 0, 0, ""

local function einstellen()
    local t, f = {}, section()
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
    return kopf .. "   ON\n" .. (zahlen():gsub(" | ", "\n"))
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
        register("display_frame", m.display_frame)
    end
    register("overlay_on", m.overlay_on)
end

return m
end }

-- ==================== FluidMotion ====================
parts[#parts + 1] = { name = "FluidMotion", old = "CalcioM_FluidMotion", load = function()
-- CalcioM Fluid Motion: softer transitions between running and standing motions, and players who play on after a stumble (memory only, the exe stays unchanged).
-- Settings: CalcioM_FluidMotion.ini next to this file.
local ffi = ffi
local m = { version = "0.4" }
if jit and jit.off then jit.off(true, true) end              -- Siders Lua-Uebersetzer ist einmal abgestuerzt: diese Datei laeuft ohne ihn
local TAG, CODE_AB = "CalcioM_FluidMotion: ", 0x1000

-- CODE_ANFANG
local CODE = table.concat {
    "e95b00000066662e0f1f840000000000e95b04000066662e0f1f8400000000004883ec384589e14489742420400fb6c589442428e8f70900004883c4",
    "38c36690e94b0c0000662e0f1f840000000000662e0f1f8400000000000f1f80000000004881ec880000004989ca4989d34889742458488b35bfefff",
    "ff48895c24504c89c30f297424404885f67410c70601000000f083460401f083460c0148b8c83d6f4301000000488b08f30f1073084885c90f84f201",
    "0000488b81700200004c8b81800100008b1546efffff85d20f847b0100004885c00f84720100004d85c00f846901000048897c24608bb86c11000083",
    "ff010f855001000048b808355e420100000048398338cfffff0f85390100004c896424708b53d04c89bc24800000000fbe83d8e8ffff4189d44189c7",
    "81fa241100000f877801000083f8150f876f0100008305d8eeffff0183f80bb802000000480f4df831d2b825090000eb0e0f1f00488d05490e00000f",
    "b704504139c40f84540100004883c2014883fa0a75e2488d057beeffff4489e2c1ea030fb65410404489e083e0070fa3c20f8371020000660fefc00f",
    "2ff00f8604010000f30f100568eeffff0f2fc60f86f30000008b0551eeffff85c07537498d90e00a00006690410fb600a8fd751d4180780d00751641",
    "8b402083f8150f875a0200004139c70f84510200004983c0744939d075d283051feeffff01488b7c2460f30f11351eeefffff30f100502eeffff4c8b",
    "6424704c8bbc2480000000f30f5cc6f30f5905e5edfffff30f58c6f30f1105f5edffffeb0f0f1f8000000000488b7c24600f28c68b8424b000000049",
    "89d84c89da4c89d1f30f1143088944242048b8c061af4101000000ffd0f30f1173084885f6740cc7460801000000f0836e0c010f28742440488b5c24",
    "50488b7424584881c488000000c3660f1f4400008b0562edffffeb9d488b7c24604c8b6424704c8bbc2480000000eb890f1f400044898c24a8000000",
    "4489fa4c899c24980000004c899424900000004c8944243848896c24684c8974247849be108aa4400100000048894c243041ffd631d24183ff0b488b",
    "4c24304889c5b80b0000000f4dd041ffd64885ed4c8b4424384c8b9424900000004c8b9c2498000000448b8c24a80000004989c60f84ea000000498d",
    "88e00a00004c89c04d85f60f84d70000000f1f80000000000fb61081e2fd000000751080780d00750a31d2443b7820480f44fa4883c0744839c175dc",
    "f3410f108e5c050000f30f10855c050000660fefd2f30fc2ca050f28d80f5705280c00000f54c10f55cb0f56c10f2f05280c0000764ef30f10856405",
    "0000f30f100d1a0c00000f2fc8763931d20f2f05100c00000f97c2488d051eecffff488b6c24684c8b742478488d947a1c0100008344900801448925",
    "90f0ffffe980fdffff0f1f0031d2ebcf0f1f4000830515ecffff01488b7c24604c8b6424704c8bbc2480000000e91ffeffff6690488b6c24684c8b74",
    "2478488d05bfebffffe93ffdffff8305dbebffff01488b7c24604c8b6424704c8bbc2480000000e9e9fdffff9066662e0f1f8400000000004881ec98",
    "00000048895c2458488b1db5ebffff48897424604889d64885db7410c70302000000f083430401f083430c0148b890dd7240010000004889f2ffd044",
    "0fb6d048b8c83d6f43010000004c8b184d85db0f8407010000498b83700200008b153aebffff4885c0740d85d2740983b86c1100000174284885db74",
    "0cc7430802000000f0836b0c01488b5c2458488b7424604489d04881c498000000c366904883beb80a00000074ce488b86b80a00004489542420488d",
    "8eb80a00004c895c24304c896424784c8da6b80a00004c89b424880000004c89bc2490000000ff5008488d8eb80a00004189c6488b86b80a0000ff50",
    "18488d8eb80a0000440fb700488b86b80a00004489442428ff50384183fe15448b5424204189c77724448b4424284c8b5c2430410fb7d08d8270f3ff",
    "ff83f82b763a8d821fefffff83f805762f4c8b6424784c8bb424880000004c8bbc2490000000e91dffffff0f1f4400008b053aeaffffe90dffffff0f",
    "1f4400004489f048897c2468488d3d11eaffff48896c24704889c5488d04404c89ac24800000004531ed4183fe0a410f9fc566443984478e0200000f",
    "8493030000488d446d00488d3dd7e9ffff66448984478e020000c684479102000000c6844790020000004489e88384876c02000001488d446d00488d",
    "0da7e9ffff664489bc418c02000081fab90c00000f841203000048b8d00e6b40010000004489542420895424284c895c2438ffd08b54242841b80500",
    "000048894424284889c148b8c0fb6a400100000089542430ffd0448b54242083f8010f8ec80200004531c98b542430488b4c242848b8e0f86a400100",
    "0000f30f101516090000ffd0448b54242085c0894424280f8e970200004139c70f8c8e020000488b86b80a00004c89e1ff10448b5424204c8b5c2438",
    "4885c00f84bf0200004c8b40184d8b4b4044895424384489f248b8108aa440010000004c89d94c894424304c894c2420ffd04c8b4424304c8b4c2420",
    "4889c2448b5424384d85c00f94c04d85c90f94c108c80f85200200004885d20f84170200004180b830590200000f8509020000418b801c60020083f8",
    "1577094139c60f85f401000080ba6106000000741e83ba10060000157715f30f10823c0600000f2f05430800000f87cd0100004489542420ba090000",
    "004c89c948b870cfa64001000000ffd0448b542420f30f1000f30f104808c744244800000000f30f5c4608f30f5c4e10f30f11442444f30f59c0f30f",
    "114c244cf30f59c9f30f58c1f30f100de80700000f2fc80f866b010000f30f1005db0700000f2f40040f8659010000f30f104e20488d4c24440f570d",
    "9807000048b8d0ca4b4001000000ffd0f30f104c244c660fefc0448b5424200f2fc80f8624010000488d446d00488d3d98e7ffff80bc479002000000",
    "7513c6844790020000014489e883848774020000014489542420ba290000004889f149b860666e400100000041ffd0ba280000004889f149b860666e",
    "400100000089c741ffd0660fefc0660fefc9448b54242001f8f30f2ac0f30f59052b070000f30f5c0527070000f30f5e05230700000f2fc87719f30f",
    "1015fe0600000f28caf30fc2c8010f54d10f55c80f56ca4585d20f85ea0000008b055ae9ffff85c0746ef30f590dee060000f30f1005ea060000f30f",
    "5cc1f30f2cc0034424284139c77c4d486bc506488d35c2e6ffff80bc3091020000007528c6843091020000014489e84489fa488d35a3e6ffff2b5424",
    "28019486840200008384867c0200000141ba01000000662e0f1f840000000000488b7c2468488b6c24704c8b6424784c8bac24800000004c8bb42488",
    "0000004c8bbc2490000000e93cfbffff0f1f40000fbf84478c0200004139c70f8d8cfcffffe957fcffff662e0f1f8400000000004489542420498b43",
    "404489f24c89d948b8108aa44001000000ffd0448b542420eb8e488d446d00488d3502e6ffff80bc4691020000000f8564ffffff486bc5064489fa2b",
    "542428c6840691020000014489e801948684020000e942ffffff669048b860c26e40010000004883ec5848895c243889d348897424404889ce48897c",
    "24484489cff30f11542470ffd0f30f1054247089c2488b05cce5ffff4885c0740bc70003000000f08340040148a1c83d6f43010000004885c00f84d9",
    "010000488b8070020000448b0d73e5ffff4585c90f84a8010000448b8424880000004585c00f84970100004885c00f848e01000083b86c110000010f",
    "85810100008d47ec3ddc0000000f87730100008d049b8d0cffc1e0028d0c4f39c80f8c5f010000488b86b80a0000488d8eb80a00008954242c4c8974",
    "245048894c2420f30f11542470ff5008488b4c24204189c6488b86b80a0000ff50188b54242c0fb7008d883bf3ffff6683f92e0f87330100004183fe",
    "150f8729010000662dc70cf30f105424706683f827771448b9feffffff38ffffff480fa3c10f83050100008b8c248000000085c90f88f60000003bbc",
    "24800000000f8ce9000000b8cdcccccc448d547f044c0fafd08b8424800000008d480b83c00c49c1ea224439d1440f4dd085d20f85c20000004531c0",
    "4c8d0d41e4ffff4183fe0a4489f7410f9fc04180bc392c03000000751541c684392c030000014489c04183848114030000018b0520e7ffff85c0747c",
    "4139da7d774489d244895424204889f148b860c26e4001000000448944242cffd089c285c074558b44242c4c8d0ddae3ffff2b5c2420ba0100000041",
    "c684392c030000004c8b742450418384811c0300000141019c8124030000488b5c2438488b74244089d0488b7c24484883c458c30f1f40008b05a2e3",
    "ffffebde4c8b742450ebd74489f0488d0d7fe3ffffc684012c030000004c8b742450ebbe4883ec58488b059de3ffff4989c94885c0740bc700040000",
    "00f08340040148a1c83d6f43010000004885c0743b4c8b90700200008b0546e3ffff85c0740f4d85d2740a4183ba6c11000001742348b8b04c844001",
    "0000004c89c9ffd04883c4580fb6c0c30f1f40008b0512e3ffffebdd4983b9b80a00000074d3498b81b80a0000498d89b80a00004c89442470488954",
    "246848895c2438488974244048897c24484c894c246048894c24204c89542428ff50084c8b4c2460488b4c242089c389c7498b81b80a0000ff502883",
    "fb154c8b4c2460488b5424684c8b44247089c60f874b0100004c8b5424284c8d1d7fe2ffff4c89742450418b9a981100004189fa4b8d04524189de41",
    "3b9c8370030000721f413b9c83740300007215413b9c8378030000733366662e0f1f8400000000004b8d045241c78483780300000000000041c78483",
    "740300000000000041c7848370030000000000004b8d045283fe0d0f846b010000498d0483c780780300000000000083fe110f848d01000083fe1075",
    "074489b0740300004c894424704c89c948b8b04c8440010000004c89542420ffd04c8b4424700fb6c0418b480883e95885c0746283f901775d83ff0a",
    "41b848030000ba5c0300004c8b542420490f4ed04c8d1d99e1ffff4189c84c01da428304820183fe0d4f8d0452745d478b8c83700300004585c97411",
    "4589f1472b8c83700300004183f928766085c9750983fe100f858a000000488b5c2438488b742440488b7c24484c8b7424504883c458c390488b5c24",
    "38488b742440488b7c2448e909feffff0f1f40004589f1472b8c83780300004531c04183f91e410f97c04109c8743d4183f91e76ad834208018b0d41",
    "e4ffff85c9749f83421001488b5c243831c0488b742440488b7c24484c8b7424504883c458c3662e0f1f8400000000004b8d0c52458b848b74030000",
    "4585c00f8461ffffff4489f3412b9c8b7403000083fb280f874dffffff83420c01eb9e90418b9c837803000085db74104489f3412b9c837003000083",
    "fb01760c4b8d04524589b483780300004b8d04524589b48370030000e97ffeffff4489b070030000e973feffff662e0f1f8400000000009025092909",
    "2b09830984098909c409c509b50ab60a662e0f1f84000000000066900000008000000000000000000000000000001042ae47a141ae47a1c10000803f",
    "1f85eb3e000010410000c03f0000003f0000704200000c420000004100000841",
}
-- CODE_ENDE
local function hex(s) return (s:gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end)) end
CODE = hex(CODE)

local STELLEN = { { 0x1406E6268, "e853ff4001f30f108d58370000", 0x1000 },       -- hands motion and blend time to the engine
    { 0x1425DF230, 0x14072DD90, 0x1010 },                     -- stumble: may he run on now?
    { 0x14078CBB8, "e8a3f6f5ff", 0x1020 },                      -- tackle: may he run on now?
    { 0x140933B33, "e87811f1ff", 0x1040 } }                      -- contact: does he stumble or fall?
local PRUEFEN = {
    { 0x14072DD90, "48894c2408535657415441554881" }, { 0x14072EF9F, "ff90f8000000" },   -- the game's own rule and its call
    { 0x1406B0ED0, "4883ec3848c7442420feffffff" }, { 0x1406AFBC0, "4c8bc981fa25110000720c" }, { 0x1406AF8E0, "40534883ec300f297424200f28f2" },
    { 0x140A6CF70, "81fafa000000730f8bc2488d" }, { 0x1404BCAD0, "40534883ec600f297c24500f" },
    { 0x1406E6660, "48895c2408574883ec200fbe" }, { 0x140A48A10, "83fa1a73124863c24805bf00" },
    { 0x141AF61C0, "488bc455535657415441554156" },
    { 0x1406EC260, "48895c2408574883ec300f29" }, { 0x14078CAA9, "40b501eb034032ed" }, { 0x14078CBAF, "0f28d7418bd7488bce" },   -- tackle: the question, "he played the ball" and what the call gets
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
    local t, f = {}, section()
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
    ffi.cast("int32_t*", block + 0x268)[0] = t.play_on == 0 and 0 or 1
    ffi.cast("int32_t*", block + 0x310)[0] = t.tackle_recovery == 1 and 1 or 0
    ffi.cast("int32_t*", block + 0x344)[0] = t.steady_after_fall == 1 and 1 or 0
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
    return string.format("motions started %d, softened %d (last %.2f -> %.2f s), controlled player left alone %d, ball contact and others left alone %d; stumbles home/away %d/%d, free ball in front %d/%d, ran on earlier %d/%d, ticks waited after the first chance %d/%d",
        u(0x20), u(0x24), f(0x30), f(0x34), u(0x28), u(0x2c), u(0x26c), u(0x270), u(0x274), u(0x278), u(0x27c), u(0x280), u(0x284), u(0x288)) .. string.format("; tackles with the ball played but held to the end home/away %d/%d, free sooner %d/%d, ticks saved %d/%d", u(0x314), u(0x318), u(0x31c), u(0x320), u(0x324), u(0x328)) .. string.format("; contacts home/away: stumbles %d/%d, falls %d/%d, right after a fall or slide %d/%d, right after a stumble %d/%d, prevented %d/%d", u(0x348), u(0x35c), u(0x34c), u(0x360), u(0x350), u(0x364), u(0x354), u(0x368), u(0x358), u(0x36c)) .. string.format("; overhead kicks outside/inside the box: controlled %d/%d, home %d/%d, away %d/%d (last motion %d)", u(0x478), u(0x47c), u(0x480), u(0x484), u(0x488), u(0x48c), u(0x490))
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
            kasten[3] > 0 and "STOPPED INSIDE OUR CODE" or "not inside our code", kasten[0], kasten[2], kasten[1], kasten[4], os.date("%Y-%m-%d %H:%M:%S", kasten[5])))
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
    return string.format("%s   ON, level %d%s\nMotions started:   %d     softened %d     last %.2f -> %.2f s\nLeft alone:   ball contact and others %d     player you control %d\nStumbles:   %d     free ball in front %d     ran on earlier %d%s",
        kopf, stufe, u(0x14) == 1 and "   (also the player you control)" or "", u(0x20), u(0x24), f(0x30), f(0x34), u(0x2c), u(0x28), u(0x26c) + u(0x270), u(0x274) + u(0x278), u(0x27c) + u(0x280), u(0x268) == 0 and "   (play_on = 0)" or "")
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
        register("display_frame", m.display_frame)
    end
    register("overlay_on", m.overlay_on)
end

return m
end }

-- ==================== PlayerSwitch ====================
parts[#parts + 1] = { name = "PlayerSwitch", old = "CalcioM_PlayerSwitch", load = function()
-- CalcioM Player Switch 0.2 for SP Football Life 2027
-- Changing the player with the right stick: the one you point at, distance only decides between two in the same direction.
-- Only your own pads and only in open play. The AI, L1 and the automatic switch stay as they are, online matches are left alone.
local m = { version = "0.2" }
local ffi = ffi                                              -- needs luajit.ext.enabled = 1 in sider.ini
if jit and jit.off then jit.off(true, true) end              -- Sider's Lua compiler crashed once, this file runs without it
local TAG = "CalcioM_PlayerSwitch: "
-- CODE_ANFANG
local CODE = table.concat {
    "48a1c83d6f43010000004885c07459488b90700200008b0decefffff85c9743f4885d2743a4883b88001000000743083ba6c11000001752748b9402d",
    "4a430100000048ba482d4a43010000004839117507c3660f1f4400008305bdefffff0131c0c3660f1f4400008b159aefffffc3904881ecd80000008b",
    "84241801000048899c24a80000004489cbf30f109424080100004889b424b00000004489c6f30f109c2400010000894424380fb68424100100004889",
    "bc24b80000004889cf0f297424608944243048b85050a540010000000f297c2470440f29842480000000440f298c2490000000f30f11542428f30f11",
    "5c2420ffd083053cefffff014189c0830536efffff01e8f5feffff4885c04889c10f94c083fb150f97c208d00f852b02000083fe010f872202000089",
    "d8baa38b2eba480fafc248c1e82339f00f850b020000f30f10ac24000100000f2f2d520600000f86f5010000f30f1005480600000f2fc50f86e40100",
    "00f30f10a42408010000660fefc00f2fe00f82ce010000f30f1005250600000f2fc40f82bd0100008d949bbb0300004c89b424c8000000448d8c8025",
    "0300004c8bb1700200008d14d500000000468d0ccd00000000488b14114e8b0c094885d20f84400300004d85c90f8437030000f30f1005d105000083",
    "0526eeffff01660feff64d8d992c4c0000832d44eeffff01f30f109a5c050000f30f59c4f30f1092640500004889c2f7d8f30f58059b05000048f7da",
    "89c6f30f103d7a05000081e2b80100004889ac24c000000083e60b4489c54c89bc24d00000004d89f041bfffffffff4989ce4889bc24e0000000440f",
    "28c8488dbc11d81d000089d9498d99004c00000f1f4400004c8b1739f1745e4d85d274598d864817000041803c0000744c80bc24100100000075068b",
    "0385c0743c498b8680010000488d90e00a0000eb140f1f80000000004883c0744839c20f84d30000008078060075ed440fb6084181e1fd00000075e0",
    "39702075db4883c3044883c72883c6014c39db758b488bbc24e00000004189e84183ffff0f8474020000f3480f2cc64084ed0f8513020000890d12ed",
    "ffff44893d0fedffffc70509edffffff000000890507edffff8305e4ecffff0144893f488bac24c000000041b8010000004c8bb424c80000004c8bbc",
    "24d00000000f287424600f287c24704489c0488b9c24a8000000488bb424b0000000440f28842480000000488bbc24b8000000440f288c2490000000",
    "4881c4d8000000c30f1f4000f3410f10a25c050000f3410f108a64050000f30f5ce3f30f5cca0f28c40f28e9f30f59c4f30f59e9f30f58c50f2f0519",
    "0400000f860cfffffff30f102de70300000f2fe80f86fbfefffff30f51e8898c24f8000000440f28c50f28c448b8402da940010000004c895c24584c",
    "89442450f30f1154244cf30f115c2448ffd0f30f5905a6030000f30f105c2448f30f5c8424000100000f2f0594030000f30f1054244c4c8b4424504c",
    "8b5c24588b8c24f80000000f868cfefffff30f100d730300000f2fc80f867bfeffff0f2f0567030000f30f100d630300000f86d500000090f30f5cc1",
    "0f2f054d03000077f3660fefe40f28e80f28c8f30fc2c4010f570d4d0300000f54c80f55c50f56c10f2f05310300000f872cfeffff410f28c8660fef",
    "edf3410f5cc9660f7ec80f28e10f57251c030000f30fc2cd01660f6ee84489f80f54e10f55cd0f56ccf30f590df7020000f30f58c80f28e10f2ff9f3",
    "0f5dcff30fc2e7010f47c60f28f90f54c40f55e60f56e04189c70f28f4e9c7fdffff4c8bb424c8000000e932feffff8b17890dfdeaffff44893dfaea",
    "ffff8915f8eaffff8905f6eaffff4139d70f84edfdffffe9e1fdfffff30f1025840200000f2fe00f8628ffffff66662e0f1f840000000000f30f58c1",
    "0f2fe077f7e90fffffff83059feaffff01488bac24c00000004c8bb424c80000004c8bbc24d0000000e9bbfdffff0f1f0066662e0f1f840000000000",
    "574889d7564c89c6534883ec40488b8424900000008b9c248800000048894424308b842480000000895c24288944242048b840a5434001000000ffd0",
    "83054deaffff014189c183f8067507830542eaffff0183fb1776114883c4404489c85b5e5fc3660f1f440000e8f3f9ffff4885c00f844a0100006bd3",
    "7448039080010000488b80700200008b8898110000837a34020f84c10000004531c0418d41fb83f8010f8689000000488d5304488d05aee9ffff48c1",
    "e2044801c2448b124585d27421448b942480000000443952040f841d0100004889da48c1e204c7440240000000004883c30448c1e3044801d88b1085",
    "d20f8460ffffff4509c80f8557ffffffc70000000000f30f10400841b906000000f30f1107f30f10400cf30f1106830553e9ffff01e92dffffff660f",
    "1f4400004883c304488d0525e9ffff48c1e304c70418000000008b04184883c4404489c85b5e5fc30f1f4000837a38110f8735ffffff4183f9067578",
    "85c9b801000000f30f10070f44c84883c304488d05dfe8ffff4531c948c1e3044801d88b9c24800000008908895804f30f114008f30f1006f30f1140",
    "0c4489c8c70600000000c707000000004883c4405b5e5fc30f1f400048c1e304488d0595e8ffffc744034000000000e97ffeffff0f1f840000000000",
    "41b801000000e9affeffff0f1f4400002b0a83f91b0f86e7feffffe9d3feffff286b6e4e000034c4000034440000c03f0000d8410000a04000103d45",
    "e12e65420000fac40000fa44000034430000b443000034c300004842cdcc4c3e0000803e00000080000000000000000000000000",
}
-- CODE_ENDE
local function hex(s) return (s:gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end)) end
CODE = hex(CODE)
-- place, bytes of the game, our code, length
-- place, call of the game, name
local HAKEN = { { 0x140438B3A, "e811c56100", "wahl" }, { 0x140438853, "e8e81c0000", "lesen" } }
local PRUEFEN = {
    { 0x140A55050, "4c8bdc554157498dab58ffffff4881ec98010000" },     -- the game's choice
    { 0x140439E50, "40534883ec20" },
    { 0x14043A540, "4053555657415641574883ec58" },           -- reading the command
    { 0x140A92D40, "4883ec380f297424200f57e4" },             -- arc tangent
}
local WAHL, LESEN = 0x1070, 0x15a0                                     -- offsets of the two functions, set by bau.sh
local block, ini, stand, an = nil, nil, "off", false

local function u(o) return ffi.cast("uint32_t*", block + o) end
local function eigener_block(h)
    local x = memory.read(h[1], 5)
    if not x or x:byte(1) ~= 0xE8 then return nil end
    local ab = h[3] == "wahl" and WAHL or LESEN
    local b = h[1] + 5 + memory.unpack("i32", x:sub(2, 5)) - ab
    if b < 0x10000 or b >= 0x140000000 or b % 0x1000 ~= 0 then return nil end
    if memory.read(b, 7) == "CSWITCH" and memory.read(b + 0x1000, #CODE) == CODE then return b end
end
local function einbauen()
    local da, frei = nil, 0
    for _, h in ipairs(HAKEN) do
        local b = eigener_block(h)
        if b and (da == nil or da == b) then da = b
        elseif memory.read(h[1], #h[2] / 2) == hex(h[2]) then frei = frei + 1
        else return string.format("0x%x is different from what was expected", h[1]) end
    end
    if da and frei == 0 then block = da return nil, "connected again" end
    if da then return "only one of the two places is ours" end
    for _, p in ipairs(PRUEFEN) do if memory.read(p[1], #p[2] / 2) ~= hex(p[2]) then return string.format("0x%x is different from what was expected", p[1]) end end
    if not ffi.__calciom_wechsel then
        ffi.cdef [[ void* calciom_wechsel_VirtualAlloc(void*, size_t, uint32_t, uint32_t) __asm__("VirtualAlloc"); ]]
        ffi.__calciom_wechsel = true
    end
    local b
    for a = 0x13f000000, 0xc8000000, -0x100000 do
        local p = ffi.C.calciom_wechsel_VirtualAlloc(ffi.cast("void*", a), 0x2000, 0x3000, 0x40)
        if p ~= nil then b = tonumber(ffi.cast("uint64_t", p)) break end
    end
    if not b then return "no memory near the exe" end
    ffi.copy(ffi.cast("void*", b + 0x1000), CODE, #CODE)
    ffi.copy(ffi.cast("void*", b), "CSWITCH\0" .. memory.pack("u32", 0), 12)
    block = b
    for _, h in ipairs(HAKEN) do memory.write(h[1] + 1, memory.pack("i32", b + (h[3] == "wahl" and WAHL or LESEN) - (h[1] + 5))) end
    return nil, "installed"
end
local function einstellen()
    local f, w = section(), nil
    if f then w = ("\n" .. (f:read(4096) or "")):match("\n%s*direct_stick%s*=%s*(%d)") f:close() end
    an = w == "1"
    u(0x08)[0] = an and 1 or 0
end
local function text()
    return string.format("%s | switches by stick %d, other than the game %d (last: %d -> %d instead of %d, %d degrees beside the stick), nobody there %d, kept over the lock %d, online untouched %d, same as the game %d | pads asked %d, stick inputs %d, choices %d, left alone %d",
        an and "on" or "off", u(0x0c)[0], u(0x10)[0], u(0x20)[0], u(0x24)[0], u(0x28)[0], u(0x2c)[0], u(0x14)[0], u(0x18)[0], u(0x1c)[0], u(0x0c)[0] - u(0x10)[0] - u(0x14)[0], u(0x30)[0], u(0x34)[0], u(0x38)[0], u(0x3c)[0])
end
local gezeigt, bilder = nil, 0
function m.display_frame()                                   -- one line in the log about once a minute, also when nothing was switched: then it shows where the input ended
    bilder = bilder + 1
    if bilder < 5000 then return end
    bilder = 0
    local z = text()
    if z ~= gezeigt then gezeigt = z log(TAG .. z) end
end
function m.overlay_on()
    if not block then return TAG .. "nothing changed: " .. stand end
    einstellen()
    return "Player switch with the right stick: " .. text()
end
function m.init(ctx)
    if not ffi then log(TAG .. "nothing changed: ffi is missing (luajit.ext.enabled = 1 in sider.ini)") return end
    ini = ctx.sider_dir .. "modules\\CalcioM_PlayerSwitch.ini"
    local fehler, ok = einbauen()
    stand = fehler or ok
    if fehler then log(TAG .. "nothing changed: " .. fehler)
    else einstellen() log(TAG .. ok .. ", " .. (an and "on" or "off")) register("display_frame", m.display_frame) end
    register("overlay_on", m.overlay_on)
end
return m
end }

local EVENTS = { "display_frame" }
function m.overlay_on()
    local t = { "CalcioM Movement & Control " .. m.version }
    for _, p in ipairs(parts) do
        if p.broken then t[#t + 1] = p.name .. "   STOPPED after an error in " .. p.broken .. " (see sider.log)"
        elseif p.off then t[#t + 1] = p.name .. "   OFF: " .. p.off
        else
            local first = true
            for z in (call(p, "overlay_on") or p.name .. "   OFF (see sider.log)"):gmatch("[^\n]+") do
                if first then t[#t + 1] = (z:gsub("^CalcioM ", "")); first = false elseif z:find("^Switched off") then t[#t + 1] = "   " .. z end
            end
        end
    end
    return table.concat(t, "\n")
end
function m.init(ctx)
    local dir, old = ctx.sider_dir .. "modules\\", {}
    local f = io.open(ctx.sider_dir .. "sider.ini", "r")
    if f then for z in f:lines() do local x = active(z); if x then old[x:match("[^\\/]*$"):lower()] = true end end; f:close() end
    log(TAG .. "version " .. m.version)
    take_over(dir)
    for _, p in ipairs(parts) do
        p.dir, p.on, p.busy = dir, {}, {}
        if old[(p.old .. ".lua"):lower()] then
            p.off = "the old " .. p.old .. ".lua is still in sider.ini, remove that line"
            log(TAG .. p.name .. " is OFF here: " .. p.off)
        else running = p; p.load().init(ctx); running = nil end
    end
    for _, e in ipairs(EVENTS) do
        -- Kept in m: Sider holds registered functions in a separate Lua state, without our own reference they are freed and the game crashes.
        m[e] = function(...)
            local r
            for _, p in ipairs(parts) do local x = call(p, e, ...); if r == nil then r = x end end
            return r
        end
        ctx.register(e, m[e])
    end
    ctx.register("overlay_on", m.overlay_on)
end
return m
