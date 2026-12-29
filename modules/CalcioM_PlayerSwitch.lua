-- CalcioM Player Switch 0.1 for SP Football Life 2027
-- Changing the player with the right stick: the one you point at, distance only decides between two in the same direction.
-- Only your own pads and only in open play. The AI, L1 and the automatic switch stay as they are, online matches are left alone.
local m = { version = "0.1" }
local ffi = ffi                                              -- needs luajit.ext.enabled = 1 in sider.ini
if jit and jit.off then jit.off(true, true) end              -- Sider's Lua compiler crashed once, this file runs without it
local TAG = "CalcioM_PlayerSwitch: "
-- CODE_ANFANG
local CODE = table.concat {
    "48a1c83d6f43010000004885c07459488b90700200008b0decefffff85c9743f4885d2743a4883b88001000000743083ba6c11000001752748b9402d",
    "4a430100000048ba482d4a43010000004839117507c3660f1f4400008305bdefffff0131c0c3660f1f4400008b159aefffffc3904881ecd80000008b",
    "84241801000048899c24a80000004489cbf30f109424080100004889b424b00000004489c6f30f109c2400010000894424380fb68424100100004889",
    "bc24b80000004889cf0f297424608944243048b85050a540010000000f297c2470440f29842480000000440f298c2490000000f30f11542428f30f11",
    "5c2420ffd04189c0e803ffffff4885c04889c10f94c083fb150f97c208d00f852902000083fe010f872002000089d8baa38b2eba480fafc248c1e823",
    "39f00f8509020000f30f10ac24000100000f2f2d300600000f86f3010000f30f1005260600000f2fc50f86e2010000f30f10a42408010000660fefc0",
    "0f2fe00f82cc010000f30f1005030600000f2fc40f82bb0100008d949bbb0300004c89b424c8000000448d8c80250300004c8bb1700200008d14d500",
    "000000468d0ccd00000000488b14114e8b0c094885d20f843e0300004d85c90f8435030000f30f1005af050000830534eeffff01660feff64d8d992c",
    "4c0000f30f109a5c050000f30f1092640500004889c2f7d8f30f59c448f7da89c6f30f103d67050000f30f58057305000081e2b80100004889ac24c0",
    "00000083e60b4c89bc24d00000004489c541bfffffffff4d89f04889bc24e00000004989ce488dbc11d81d000089d9440f28c8498d99004c0000662e",
    "0f1f8400000000004c8b1739f1745e4d85d274598d864817000041803c0000744c80bc24100100000075068b0385c0743c498b8680010000488d90e0",
    "0a0000eb140f1f80000000004883c0744839c20f84d30000008078060075ed440fb6084181e1fd00000075e039702075db4883c3044883c72883c601",
    "4c39db758b488bbc24e00000004189e84183ffff0f8474020000f3480f2cc64084ed0f8513020000890d22edffff44893d1fedffffc70519edffffff",
    "000000890517edffff8305f4ecffff0144893f488bac24c000000041b8010000004c8bb424c80000004c8bbc24d00000000f287424600f287c247044",
    "89c0488b9c24a8000000488bb424b0000000440f28842480000000488bbc24b8000000440f288c24900000004881c4d8000000c30f1f4000f3410f10",
    "a25c050000f3410f108a64050000f30f5ce3f30f5cca0f28c40f28e9f30f59c4f30f59e9f30f58c50f2f05f90300000f860cfffffff30f102dc70300",
    "000f2fe80f86fbfefffff30f51e8898c24f8000000440f28c50f28c448b8402da940010000004c895c24584c89442450f30f1154244cf30f115c2448",
    "ffd0f30f590586030000f30f105c2448f30f5c8424000100000f2f0574030000f30f1054244c4c8b4424504c8b5c24588b8c24f80000000f868cfeff",
    "fff30f100d530300000f2fc80f867bfeffff0f2f0547030000f30f100d430300000f86d500000090f30f5cc10f2f052d03000077f3660fefe40f28e8",
    "0f28c8f30fc2c4010f570d2d0300000f54c80f55c50f56c10f2f05110300000f872cfeffff410f28c8660fefedf3410f5cc9660f7ec80f28e10f5725",
    "fc020000f30fc2cd01660f6ee84489f80f54e10f55cd0f56ccf30f590dd7020000f30f58c80f28e10f2ff9f30f5dcff30fc2e7010f47c60f28f90f54",
    "c40f55e60f56e04189c70f28f4e9c7fdffff4c8bb424c8000000e932feffff8b17890d0debffff44893d0aebffff891508ebffff890506ebffff4139",
    "d70f84edfdffffe9e1fdfffff30f1025640200000f2fe00f8628ffffff66662e0f1f840000000000f30f58c10f2fe077f7e90fffffff8305afeaffff",
    "01488bac24c00000004c8bb424c80000004c8bbc24d0000000e9bbfdffff0f1f0066662e0f1f840000000000574889d7564c89c6534883ec40488b84",
    "24900000008b9c248800000048894424308b842480000000895c24288944242048b840a5434001000000ffd04189c183fb17760c4883c4404489c85b",
    "5e5fc390e81bfaffff4885c00f844a0100006bd37448039080010000488b80700200008b8898110000837a34020f84c10000004531c0418d41fb83f8",
    "010f8689000000488d5303488d05d6e9ffff48c1e2044801c2448b124585d27421448b942480000000443952040f84150100004889da48c1e204c744",
    "0230000000004883c30348c1e3044801d88b1085d20f8465ffffff4509c80f855cffffffc70000000000f30f10400841b906000000f30f1107f30f10",
    "400cf30f110683057be9ffff01e932ffffff660f1f4400004883c303488d054de9ffff48c1e304c70418000000008b04184883c4404489c85b5e5fc3",
    "0f1f4000837a38110f8735ffffff4183f906757085c9b801000000f30f10070f44c84883c303488d0507e9ffff4531c948c1e3044801d88b9c248000",
    "00008908895804f30f114008f30f1006f30f11400c4489c8c70600000000c707000000004883c4405b5e5fc30f1f400048c1e304488d05bde8ffffc7",
    "44033000000000e984feffff41b801000000e9b7feffff0f1f4400002b0a83f91b0f86effeffffe9dbfeffff286b6e4e000034c4000034440000c03f",
    "0000d8410000a04000103d45e12e65420000fac40000fa44000034430000b443000034c300004842cdcc4c3e0000803e000000800000000000000000",
    "00000000",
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
local WAHL, LESEN = 0x1070, 0x1590                                     -- offsets of the two functions, set by bau.sh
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
    local f, w = io.open(ini, "r"), nil
    if f then w = ("\n" .. (f:read(4096) or "")):match("\n%s*direct_stick%s*=%s*(%d)") f:close() end
    an = w == "1"
    u(0x08)[0] = an and 1 or 0
end
local function text()
    return string.format("%s | switches by stick %d, other than the game %d (last: %d -> %d instead of %d, %d degrees beside the stick), nobody there %d, kept over the lock %d, online untouched %d",
        an and "on" or "off", u(0x0c)[0], u(0x10)[0], u(0x20)[0], u(0x24)[0], u(0x28)[0], u(0x2c)[0], u(0x14)[0], u(0x18)[0], u(0x1c)[0])
end
local gezeigt, bilder = 0, 0
function m.display_frame()                                   -- one line in the log about once a minute, only if something happened
    bilder = bilder + 1
    if bilder < 5000 then return end
    bilder = 0
    local n = u(0x0c)[0]
    if n ~= gezeigt then gezeigt = n log(TAG .. text()) end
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
    else einstellen() log(TAG .. ok .. ", " .. (an and "on" or "off")) ctx.register("display_frame", m.display_frame) end
    ctx.register("overlay_on", m.overlay_on)
end
return m
