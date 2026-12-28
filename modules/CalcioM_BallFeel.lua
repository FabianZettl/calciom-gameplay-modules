-- CalcioM Ball Feel 1.0: skilled players get into a dribble slightly sooner after their first touch. Settings: CalcioM_BallFeel.ini
local ffi = ffi
local m = { version = "1.0" }
local TAG, CODE_AB = "CalcioM_BallFeel: ", 0x1000
local CODE = table.concat {
    "e90b00000066662e0f1f8400000000004157415641554154554489c5574889cf564889d6534881ecb8000000488b1d3df0ffff0f29b424900000000f",
    "29bc24a00000004885db7458448b23c703010000008b430483c00189430448b8d095794001000000ffd00fb6c085c07449c74308010000004489230f",
    "28b424900000000f28bc24a00000004881c4b80000005b5e5f5d415c415d415e415fc30f1f44000048b8d095794001000000ffd00fb6c085c075c445",
    "31e48b0554efffff85c0751031c04885db75a6ebae0f1f80000000004885ff74eb4885f674e648b8c83d6f43010000004c8b280fb686582400008d50",
    "ff80fa1477ca4d85ed74c5440fbef03c0b74bd438d84b6bf0400004d8bbd700200004d8b5540c1e00348984c01e84c8b004c8b8eb80a00004d85ff74",
    "934d85d24c8954243874894d85c04c894424400f847bffffff4d85c90f8472ffffff4183bf6c110000010f8564ffffff4180bf3f130000000f8556ff",
    "ffff488d8eb80a00004c894c2450498b411848894c2448ffd04c8b4c2450488b4c24480fb700668944245c498b4120ffd04c8b4c24504c8b4424400f",
    "b6004c8b54243889c283e80183f802760c83ea0680fa010f87fffeffff0fb74708663d5d0a0f84f1feffff663dbd0b0f84e7feffff0fb74c245c6681",
    "f9420e894c24500f94c26681f97c0f0f94c008d00f85c6feffff81f9241100000f87bafeffff4d8b9d800100004d85db0f84db07000031d24183fe0a",
    "498d8be00a00000f9fc201d2eb13660f1f4400004983c3744939cb0f84b4070000410fb60339d075eb41807b0d0075e4453b732075deb8edb006144c",
    "895424784c8944247048c1e0044c894c24684c895c2440ffd04489f24c89e94889442438b8a1480a1448c1e004ffd048837c2438004c8b5c24404c8b",
    "4c24684c8b44247048894424604c8b5424780f8414feffff488b4c24384c899c24880000004c89842480000000488b014c895424784885c00f84eefd",
    "ffff48837c2460000f84e2fdffff0fb754245c488b014869d2900300004801d00fb650040fb640018954246883e80183fa020f87b8fdffff89442470",
    "83f8040f87abfdffff498b4138488b4c2448ffd04531c98b542450488b4c24388944244031c0f30f1015ae07000049bbd0036b400100000089442420",
    "41ffd331d2448b4c2470488b4c243889542420f30f10158507000049bbd0036b40010000008944245c8b54245041ffd3448b4c24684c8b5424788944",
    "24484c8b8424800000004585c94c8b9c2488000000744bb80db106144c895c2478488b4c24384183e9014c8944247048c1e0048b5424504c89542468",
    "f30f101520070000ffd08b4c24484c8b5c24784c8b4424704c8b54246839c10f4dc189442448b8af1428004c899c24800000004c89d14c8944247848",
    "c1e00bffd0458b9f981100004d63fe4c8b4424784c89fa4c8d0de6ebffff48c1e20544895c2468498d0c118b51784129d34183fb0644895c24704c8b",
    "9c24800000000f87540500008b517c395424400f8c47050000448b54245c44395424400f8d0a010000f30f108980000000f30f1000f30f1091840000",
    "008b4c2470f30f5cc1f30f104808f30f5cca85c97446f30f59c9498d5704f30f59c048c1e2054c01caf30f58c1660fefc9f30f2ac9f30f51c0f30f5e",
    "c1f30f104a0cf30f59052e060000f30f59052a0600000f2fc17605f30f11420c498d5704f30f104004488b4c24604c899c248000000048c1e2054c89",
    "44247849baf09e4340010000004c01ca48894424704881c15c050000f30f114208c64214014889c241ffd2488b4c2460ba051d020a0f28c848c1e205",
    "f30f108154050000ffd2660fefc9488b4424704c8b4424780f2fc84c8b9c24800000004c8d0daeeaffff76070f5705c5050000498d570448c1e2054c",
    "01caf30f1142104c89fa8b4c246848c1e2054c01ca894a788b4c2440894a7cf30f1000f30f118280000000f30f104008f30f118284000000498d5704",
    "48c1e2054c01ca0fb64a1584c97513c64215018b1573eaffff83c20189156aeaffff8b542448395424400f8ef0faffff8d4dfc894c246883f9010f86",
    "3f0400008b1532eaffff85d20f84d2faffff83ed0883fd020f87c6faffff488b4c2460f30f1000f30f104808f30f5c815c050000f30f5c8964050000",
    "f30f59c0f30f59c9f30f58c1f30f100dcc0400000f2fc80f869f040000b801e96f284c89442460ba3e00000048c1e003488b08482de87d9901ffd048",
    "89c54885c00f8461faffffb8399807144889f24889f948c1e004ffd0f30f1015700400008b54245089c6b8b157030a488b4c243848c1e005ffd089c7",
    "85f60f8e28faffff807d28004c8b4424604c8d0d58e9ffff7446b82d531e144c8944243848c1e004ffd0837c2468024c8b4424384c8d0d35e9ffff48",
    "19c083e004807d1c00f30f59440520f30f2cd00f84b60300008b44245c01d039c60f4cf039f789f00f4ec78b7c244839c70f8dbdf9ffff8d97c80000",
    "0039d00f8faff9ffff410fb68888000000410fb69087000000660fefdb660fefc001ca410fb6888900000001caf30f2ada410fb69099000000f30f59",
    "1db3030000f30f5e1daf030000f30f2ac2498d5704f30f5905a303000048c1e2054c01ca0fb64a14f30f58d884c90f8444030000f30f105208f30f10",
    "2d83030000660fefc0f30f5cd5f30f5e15770300000f2fd00f860d030000f30f100542030000f30f5dd0498d5704660fefe448c1e2054c01caf30f10",
    "4a10f30f5c0d4a030000f30f5e0d460300000f2fcc0f86cb020000f30f5dc8498d5704660feff648c1e2054c01caf30f10620cf30f5c2521030000f3",
    "0f5e251d0300000f2fe60f86060200000f2fc40f87010200000f28c8f30f102500e8fffff30f103500e8ffff0f28d3f30f103df1e7fffff30f5cf7f3",
    "0f5cd7f30f5ed6660feff60f2fd60f86bd010000f30f5dd0f30f59d40f28f08b7c244889c2f30f103dc7e7ffff29faf30f5cf7f30f59f1f30f5cc6f3",
    "0f59c2660fefd2f30f2ad289c2f30f59d0f30f58d5f30f2cca29ca39d77c038d570139d00f8e26f8ffff8b7c244039d70f8c1af8ffff498d570448c1",
    "e2054c01ca0fb64a1684c90f85c8000000c64216018b1569e7ffff83c201891560e7ffff89c28b0d5ce7ffff29fa01ca0f2f0d2502000089154be7ff",
    "ff760f8b154fe7ffff83c201891546e7ffff8b7c244844893543e7ffff893d41e7ffff89053fe7ffff8b442440890539e7ffff498d470448c1e005f3",
    "0f111d2de7ffff4c01c8f30f110526e7fffff30f10400c8b442450f30f11051de7ffff89051be7ffff410fb68087000000880505e7ffff410fb68088",
    "0000008805f8e6ffff410fb680890000008805ebe6ffff410fb680990000008805dee6ffff8b0589e6ffff85c00f94c00fb6c0e92af7ffff498d5704",
    "48c1e2054c01cac6421600c6421500c6421400c7421000000000c7420800000000c7420c000000008b54245c395424400f8d99fbffff4c89fa48c1e2",
    "054c01caf30f108280000000f30f108284000000e9dffaffff8b0541e6ffff83c001890538e6ffffe9bbf6ffff660fefd2e93efeffff660fefe4f30f",
    "5fd4f30f5fcae9f5fdffff498b95d82900004885d2745c4c8b5210410fb653104d85d2744e83fa0777498d8ae4bb000041803c0a00743c69d2d40700",
    "0083c2044c01d28b8ad007000083f96377256bc914660fefc983c108f30f10040a0f2fc17611f30f100d760000000f2fc80f8373fbffff8b05afe5ff",
    "ff83c0018905a6e5ffffe925f6ffff01d6e94efcffff660fefc9e930fdfffff30f100535000000660fefd2e9eefcfffff30f100524000000f30f102d",
    "3c0000000f28c8e940fdffff8b056ae5ffff83c001890561e5ffffe9d8f5ffff0000803f0000584266666640c520803f0000c8409a99593f00004040",
    "9a99193e0000003f3433333f0000704200008c420000344200000c4200000080000000000000000000000000",
}
local function hex(s) return (s:gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end)) end
CODE = hex(CODE)
local STELLEN = { { 0x1425E1F40, 0x1407995D0, 0x1000 } }
local PRUEFEN = {
    { 0x1407995D0, "4155415641574881ec80000000458bf84c8bea4c" },
    { 0x140798390, "48895c2410488974241848897c242041564883ec" },
    { 0x1406B0ED0, "4883ec3848c7442420feffffff488b05dc140403" },
    { 0x1406B10D0, "40534883ec300f297424200f28f24c8bc181fa25" },
    { 0x1406B10FB, "0fb64104443bc87310418bc1488b94c190000000" },
    { 0x1406B045D, "0fb641013bd8730a488b54d92048" },
    { 0x1406AF620, "40534883ec300f297424200f28f281fa25110000" },
    { 0x1406B03D0, "40534883ec300f297424200f28f2418bd94c8bc1" },
    { 0x141E532D0, "f30f10057c7b6c01c3" },
    { 0x141E5CA20, "48895c2408574883ec204863da488bf9e84b1400" },
    { 0x140A48A10, "83fa1a73124863c24805bf00" },
    { 0x140A489F8, "4805f3000000488d0480488b04c1" },
    { 0x140A57800, "33d2e969570100" },
    { 0x140439EF0, "4883ec28f30f104a08f30f1059080f2ecb" },
    { 0x14043A0A0, "f30f1015e4e415020f57db0f2fd87606" },
    { 0x1408A9297, "4183ff18420fb64421108844" },
    { 0x1408A92B6, "8b4820" },
    { 0x140A4A91A, "498dbfc8290000807f080075" },
    { 0x1408AA594, "488b4710488b48104883c10448894f20" },
    { 0x140A64790, "8b81d00700004c8bc12bc2780b4898488d1480488d0491c3" },
    { 0x140A64B6B, "f3450f114cde04f3410f1144de08" },
}
local WERTE = {
    { "enabled", 0x10, 1, 0, 1 }, { "measure_only", 0x14, 0, 0, 1 }, { "into_pass_shot", 0x18, 0, 0, 1 },
    { "max_saving", 0x1c, 25, 0, 40, 100 }, { "technique_from", 0x20, 65, 40, 98, 1 }, { "technique_full", 0x24, 92, 41, 99, 1 }, { "difficult_ball", 0x28, 50, 0, 100, 100 },
}
local block, ini, stand, naechste, naechster_log, zuletzt, letzte = nil, nil, "off", 0, 0, "", 0
local function einstellen()
    local t, f = {}, io.open(ini, "r")
    if f then
        for z in f:lines() do
            local k, v = z:match("^%s*([%w_]+)%s*=%s*(%d+%.?%d*)")
            if k then t[k] = tonumber(v) end
        end
        f:close()
    end
    for _, w in ipairs(WERTE) do
        local v = math.max(w[4], math.min(w[5], t[w[1]] or w[3]))
        if w[1] == "technique_full" then v = math.max(v, ffi.cast("float*", block + 0x20)[0] + 1) end
        if w[6] then ffi.cast("float*", block + w[2])[0] = v / w[6] else ffi.cast("int32_t*", block + w[2])[0] = v end
    end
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
    else ziel = s[1] + 5 + memory.unpack("i32", memory.read(s[1] + 1, 4)) end
    if ziel < 0x10000 or ziel >= 0x140000000 then return nil end
    local ab = s[3] - CODE_AB
    if memory.read(ziel, 0x20) == CODE:sub(ab + 1, ab + 0x20) then return ziel - s[3] end
end
local function speicher_nahe()
    if not ffi.__calciom_ballgefuehl then
        ffi.cdef [[ void* calciom_ballgefuehl_VirtualAlloc(void*, size_t, uint32_t, uint32_t) __asm__("VirtualAlloc"); ]]
        ffi.__calciom_ballgefuehl = true
    end
    for a = 0x13c000000, 0xc8000000, -0x100000 do
        local p = ffi.C.calciom_ballgefuehl_VirtualAlloc(ffi.cast("void*", a), CODE_AB + #CODE, 0x3000, 0x40)
        if p ~= nil then return tonumber(ffi.cast("uint64_t", p)) end
    end
end
local function einbauen()
    local da, frei = nil, 0
    for _, s in ipairs(STELLEN) do
        if original(s) then frei = frei + 1
        else
            local b = eigener_block(s)
            if not b or (da and da ~= b) then return string.format("0x%x is different from what was expected", s[1]) end
            da = b
        end
    end
    if da and frei == 0 then block = da return nil, "reconnected" end
    if da then return "only some of the places are redirected" end
    for _, p in ipairs(PRUEFEN) do
        if memory.read(p[1], #p[2] / 2) ~= hex(p[2]) then return string.format("0x%x is different from what was expected", p[1]) end
    end
    local b = speicher_nahe()
    if not b then return "no memory within reach of the exe" end
    ffi.copy(ffi.cast("void*", b + CODE_AB), CODE, #CODE)
    ffi.copy(ffi.cast("void*", b), "CBALLGE\0" .. memory.pack("u32", 1) .. memory.pack("u32", os.time() % 0x7fffffff + 1), 16)
    block = b
    einstellen()
    for _, s in ipairs(STELLEN) do
        if type(s[2]) == "number" then memory.write(s[1], memory.pack("u32", (b + s[3]) % 4294967296) .. memory.pack("u32", math.floor((b + s[3]) / 4294967296)))
        else memory.write(s[1], "\232" .. memory.pack("i32", b + s[3] - (s[1] + 5))) end
    end
    for _, s in ipairs(STELLEN) do if eigener_block(s) ~= b then block = nil return string.format("0x%x could not be redirected", s[1]) end end
    return nil, "installed"
end
local function u(off) return tonumber(ffi.cast("uint32_t*", block + off)[0]) end
local function f(off) return ffi.cast("float*", block + off)[0] end
local function zahlen()
    return string.format("first touches %d, released earlier %d (difficult balls %d), average saving %.0f ms | not controlled by a player, untouched %d | no stick input %d, ball too far away %d",
        u(0x2c), u(0x30), u(0x40), u(0x34) / math.max(1, u(0x30)) * 1000 / 54, u(0x38), u(0x3c), u(0x44))
end
local function zuletzt_frei()
    local w = ffi.cast("uint8_t*", block + 0x60)
    return string.format("slot %d, ratings %d/%d/%d and %d, technique %.0f: free after %d ms instead of %d ms (%.0f %%, ball %.0f km/h, animation %d)",
        u(0x48), w[0], w[1], w[2], w[3], f(0x58), (u(0x54) - u(0x4c)) * 1000 / 54, (u(0x50) - u(0x4c)) * 1000 / 54, f(0x5c) * 100, f(0x64), u(0x68))
end
local kasten
local function flugschreiber(ordner)
    if not ffi.__calciom_ballgefuehl_kasten then ffi.__calciom_ballgefuehl_kasten = true; ffi.cdef [[
        void* calciom_ballgefuehl_Datei(const char*, uint32_t, uint32_t, void*, uint32_t, uint32_t, void*) __asm__("CreateFileA");
        void* calciom_ballgefuehl_Abbild(void*, void*, uint32_t, uint32_t, uint32_t, const char*) __asm__("CreateFileMappingA");
        void* calciom_ballgefuehl_Sicht(void*, uint32_t, uint32_t, uint32_t, size_t) __asm__("MapViewOfFile"); ]] end
    local C = ffi.C
    local d = C.calciom_ballgefuehl_Datei(ordner .. "modules\\CalcioM_BallFeel.kasten", 0xC0000000, 3, nil, 4, 0x80, nil)
    if d == nil or tonumber(ffi.cast("intptr_t", d)) == -1 then return end
    local a = C.calciom_ballgefuehl_Abbild(d, nil, 4, 0, 4096, nil)
    local s = a ~= nil and C.calciom_ballgefuehl_Sicht(a, 2, 0, 0, 4096) or nil
    if s == nil then return end
    kasten = ffi.cast("uint32_t*", s)
    if kasten[5] > 0 then
        log(string.format("%slast run: %s, running place %d, finished place %d, calls %d, frames %d, last frame %s", TAG,
            kasten[0] > 0 and "STOPPED IN OUR CODE" or "not in our code", kasten[0], kasten[2], kasten[1], kasten[4], os.date("%d.%m. %H:%M:%S", kasten[5])))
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
    if u(0x30) ~= letzte then letzte = u(0x30); if letzte > 0 then log(TAG .. "last: " .. zuletzt_frei()) end end
end
function m.overlay_on()
    local kopf = "CalcioM Ball Feel " .. m.version
    if not block then return kopf .. "   OFF: " .. stand end
    if os.time() >= naechste then naechste = os.time() + 3; einstellen() end
    if u(0x10) == 0 then return kopf .. "   OFF (enabled = 0)" end
    return string.format("%s   ON, up to %.0f %%%s\nYour first touches %d     released earlier %d     average saving %.0f ms%s",
        kopf, f(0x1c) * 100, u(0x14) == 1 and "   (only measuring, changes nothing)" or "", u(0x2c), u(0x30), u(0x34) / math.max(1, u(0x30)) * 1000 / 54,
        u(0x30) > 0 and "\nLast: " .. zuletzt_frei() or "")
end
function m.init(ctx)
    if not ffi then log(TAG .. "NOTHING written: ffi is missing (luajit.ext.enabled = 1 in sider.ini)") return end
    ini = ctx.sider_dir .. "modules\\CalcioM_BallFeel.ini"
    local fehler, ok = einbauen()
    stand = fehler or ok
    if fehler then log(TAG .. "NOTHING written: " .. fehler)
    else
        log(string.format("%s%s, block 0x%x, ini %s", TAG, ok, block, einstellen() and "read" or "missing, defaults are used"))
        flugschreiber(ctx.sider_dir)
        ctx.register("display_frame", m.display_frame)
    end
    ctx.register("overlay_on", m.overlay_on)
end
return m
