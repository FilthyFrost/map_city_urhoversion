-- UrhoX Voxel World — Per-Region Streaming Loader
-- 19 region files, 7,627,137 blocks, 329 block types

local M = {}

M.minY = 0
M.maxY = 224

M.blockMap = {[1]="acacia_leaves",[2]="acacia_log",[3]="acacia_planks",[4]="acacia_sapling",[5]="activator_rail",[6]="allium",[7]="anvil",[8]="azure_bluet",[9]="beacon",[10]="bedrock",[11]="birch_leaves",[12]="birch_log",[13]="birch_planks",[14]="birch_slab",[15]="birch_stairs",[16]="black_stained_glass",[17]="black_stained_glass_pane",[18]="black_wool",[19]="block_1",[20]="block_101",[21]="block_102",[22]="block_107",[23]="block_108",[24]="block_109",[25]="block_11",[26]="block_110",[27]="block_112",[28]="block_113",[29]="block_114",[30]="block_117",[31]="block_118",[32]="block_12",[33]="block_123",[34]="block_124",[35]="block_125",[36]="block_126",[37]="block_129",[38]="block_13",[39]="block_130",[40]="block_131",[41]="block_132",[42]="block_133",[43]="block_134",[44]="block_135",[45]="block_136",[46]="block_139",[47]="block_140",[48]="block_141",[49]="block_142",[50]="block_144",[51]="block_147",[52]="block_148",[53]="block_149",[54]="block_152",[55]="block_153",[56]="block_154",[57]="block_155",[58]="block_156",[59]="block_159",[60]="block_160",[61]="block_161",[62]="block_162",[63]="block_163",[64]="block_17",[65]="block_171",[66]="block_174",[67]="block_175",[68]="block_18",[69]="block_19",[70]="block_2",[71]="block_20",[72]="block_22",[73]="block_23",[74]="block_237",[75]="block_24",[76]="block_26",[77]="block_29",[78]="block_3",[79]="block_30",[80]="block_31",[81]="block_33",[82]="block_34",[83]="block_35",[84]="block_37",[85]="block_38",[86]="block_4",[87]="block_42",[88]="block_43",[89]="block_44",[90]="block_45",[91]="block_46",[92]="block_47",[93]="block_5",[94]="block_50",[95]="block_51",[96]="block_52",[97]="block_53",[98]="block_54",[99]="block_56",[100]="block_58",[101]="block_59",[102]="block_6",[103]="block_60",[104]="block_61",[105]="block_63",[106]="block_64",[107]="block_65",[108]="block_67",[109]="block_68",[110]="block_69",[111]="block_7",[112]="block_70",[113]="block_71",[114]="block_72",[115]="block_73",[116]="block_76",[117]="block_77",[118]="block_79",[119]="block_80",[120]="block_85",[121]="block_87",[122]="block_88",[123]="block_89",[124]="block_9",[125]="block_95",[126]="block_96",[127]="block_97",[128]="block_98",[129]="blue_orchid",[130]="blue_stained_glass",[131]="blue_wool",[132]="bookshelf",[133]="brewing_stand",[134]="brick_slab",[135]="bricks",[136]="brown_carpet",[137]="brown_mushroom",[138]="brown_stained_glass",[139]="brown_stained_glass_pane",[140]="brown_terracotta",[141]="brown_wool",[142]="cake",[143]="cauldron",[144]="chest",[145]="chiseled_quartz_block",[146]="chiseled_sandstone",[147]="clay",[148]="coal_block",[149]="cobblestone_slab",[150]="cobblestone_stairs",[151]="cobblestone_wall",[152]="cobweb",[153]="cocoa",[154]="command_block",[155]="crafting_table",[156]="creeper_wall_head",[157]="cut_sandstone",[158]="cyan_stained_glass",[159]="cyan_stained_glass_pane",[160]="cyan_terracotta",[161]="cyan_wool",[162]="damaged_anvil",[163]="dandelion",[164]="dark_oak_log",[165]="dark_oak_sapling",[166]="dark_oak_slab",[167]="dark_oak_stairs",[168]="daylight_detector",[169]="dead_bush",[170]="detector_rail",[171]="diamond_block",[172]="dirt",[173]="dispenser",[174]="emerald_block",[175]="enchanting_table",[176]="end_portal_frame",[177]="end_stone",[178]="ender_chest",[179]="farmland",[180]="fern",[181]="fire",[182]="flower_pot",[183]="furnace",[184]="glass",[185]="glass_pane",[186]="glowstone",[187]="gold_block",[188]="grass",[189]="grass_block",[190]="gravel",[191]="gray_stained_glass",[192]="gray_stained_glass_pane",[193]="gray_terracotta",[194]="gray_wool",[195]="green_stained_glass",[196]="green_terracotta",[197]="green_wool",[198]="heavy_weighted_pressure_plate",[199]="hopper",[200]="iron_bars",[201]="iron_block",[202]="iron_door",[203]="iron_ore",[204]="jukebox",[205]="jungle_leaves",[206]="jungle_log",[207]="jungle_planks",[208]="jungle_slab",[209]="jungle_stairs",[210]="ladder",[211]="lapis_block",[212]="large_fern",[213]="lava",[214]="lever",[215]="light_blue_stained_glass",[216]="light_blue_stained_glass_pane",[217]="light_blue_terracotta",[218]="light_blue_wool",[219]="light_gray_carpet",[220]="light_gray_stained_glass",[221]="light_gray_stained_glass_pane",[222]="light_gray_terracotta",[223]="light_gray_wool",[224]="lilac",[225]="lily_pad",[226]="lime_terracotta",[227]="lime_wool",[228]="mossy_cobblestone_wall",[229]="mycelium",[230]="nether_brick_fence",[231]="nether_brick_slab",[232]="nether_brick_stairs",[233]="nether_bricks",[234]="nether_quartz_ore",[235]="netherrack",[236]="oak_button",[237]="oak_door",[238]="oak_fence",[239]="oak_fence_gate",[240]="oak_leaves",[241]="oak_log",[242]="oak_planks",[243]="oak_pressure_plate",[244]="oak_sapling",[245]="oak_sign",[246]="oak_slab",[247]="oak_stairs",[248]="oak_trapdoor",[249]="oak_wall_sign",[250]="obsidian",[251]="orange_terracotta",[252]="orange_tulip",[253]="orange_wool",[254]="oxeye_daisy",[255]="packed_ice",[256]="peony",[257]="pink_terracotta",[258]="pink_tulip",[259]="pink_wool",[260]="piston",[261]="piston_head",[262]="player_head",[263]="player_wall_head",[264]="poppy",[265]="potted_cactus",[266]="powered_rail",[267]="quartz_block",[268]="quartz_pillar",[269]="quartz_slab",[270]="quartz_stairs",[271]="rail",[272]="red_bed",[273]="red_carpet",[274]="red_mushroom",[275]="red_sand",[276]="red_stained_glass_pane",[277]="red_terracotta",[278]="red_tulip",[279]="red_wool",[280]="redstone_block",[281]="redstone_lamp",[282]="redstone_torch",[283]="redstone_wall_torch",[284]="redstone_wire",[285]="rose_bush",[286]="sand",[287]="sandstone",[288]="sandstone_slab",[289]="sandstone_stairs",[290]="skeleton_skull",[291]="skeleton_wall_skull",[292]="smooth_stone_slab",[293]="snow",[294]="snow_block",[295]="soul_sand",[296]="sponge",[297]="spruce_leaves",[298]="spruce_log",[299]="spruce_planks",[300]="spruce_sapling",[301]="spruce_slab",[302]="spruce_stairs",[303]="sticky_piston",[304]="stone",[305]="stone_brick_slab",[306]="stone_brick_stairs",[307]="stone_bricks",[308]="stone_button",[309]="stone_pressure_plate",[310]="terracotta",[311]="torch",[312]="trapped_chest",[313]="tripwire",[314]="tripwire_hook",[315]="vine",[316]="wall_torch",[317]="water",[318]="water_cauldron",[319]="wheat",[320]="white_stained_glass",[321]="white_stained_glass_pane",[322]="white_terracotta",[323]="white_tulip",[324]="white_wool",[325]="wither_skeleton_wall_skull",[326]="yellow_stained_glass_pane",[327]="yellow_terracotta",[328]="yellow_wool",[329]="zombie_wall_head"}

M.regions = {
    {rx=-3,rz=-4,file="r_-3_-4.bin",cols=6400,blocks=25600,minX=-1072,maxX=-1025,minZ=-1728,maxZ=-1537}
    {rx=-3,rz=-3,file="r_-3_-3.bin",cols=47872,blocks=191488,minX=-1216,maxX=-1025,minZ=-1536,maxZ=-1025}
    {rx=-3,rz=-2,file="r_-3_-2.bin",cols=34304,blocks=137216,minX=-1216,maxX=-1025,minZ=-1024,maxZ=-673}
    {rx=-2,rz=-4,file="r_-2_-4.bin",cols=114176,blocks=458994,minX=-1024,maxX=-513,minZ=-1808,maxZ=-1537}
    {rx=-2,rz=-3,file="r_-2_-3.bin",cols=262144,blocks=1160563,minX=-1024,maxX=-513,minZ=-1536,maxZ=-1025}
    {rx=-2,rz=-2,file="r_-2_-2.bin",cols=253440,blocks=1019183,minX=-1024,maxX=-513,minZ=-1024,maxZ=-513}
    {rx=-2,rz=-1,file="r_-2_-1.bin",cols=13824,blocks=55296,minX=-944,maxX=-513,minZ=-512,maxZ=-481}
    {rx=-1,rz=-4,file="r_-1_-4.bin",cols=133376,blocks=534867,minX=-512,maxX=-1,minZ=-1888,maxZ=-1537}
    {rx=-1,rz=-3,file="r_-1_-3.bin",cols=262143,blocks=1272531,minX=-512,maxX=-1,minZ=-1536,maxZ=-1025}
    {rx=-1,rz=-2,file="r_-1_-2.bin",cols=262144,blocks=1057781,minX=-512,maxX=-1,minZ=-1024,maxZ=-513}
    {rx=-1,rz=-1,file="r_-1_-1.bin",cols=19968,blocks=79872,minX=-512,maxX=-1,minZ=-512,maxZ=-1}
    {rx=-1,rz=0,file="r_-1_0.bin",cols=32256,blocks=129104,minX=-288,maxX=-1,minZ=0,maxZ=383}
    {rx=0,rz=-4,file="r_0_-4.bin",cols=37376,blocks=150070,minX=0,maxX=175,minZ=-1968,maxZ=-1537}
    {rx=0,rz=-3,file="r_0_-3.bin",cols=101888,blocks=412452,minX=0,maxX=415,minZ=-1536,maxZ=-1025}
    {rx=0,rz=-2,file="r_0_-2.bin",cols=161024,blocks=644096,minX=0,maxX=511,minZ=-1024,maxZ=-513}
    {rx=0,rz=-1,file="r_0_-1.bin",cols=32000,blocks=128000,minX=0,maxX=511,minZ=-512,maxZ=-1}
    {rx=0,rz=0,file="r_0_0.bin",cols=9216,blocks=36864,minX=0,maxX=159,minZ=0,maxZ=255}
    {rx=1,rz=-2,file="r_1_-2.bin",cols=22272,blocks=89128,minX=512,maxX=847,minZ=-704,maxZ=-513}
    {rx=1,rz=-1,file="r_1_-1.bin",cols=11008,blocks=44032,minX=512,maxX=719,minZ=-512,maxZ=-209}
}

-- Loaded region cache: key = "rx_rz", value = grid table
M._cache = {}

----------------------------------------------------------------
-- Read a single region binary → sparse grid
-- grid[y][z*512+x] = blockID   (y is world Y, x/z are local 0-511)
----------------------------------------------------------------
function M.loadRegion(path)
    local f = io.open(path, "rb")
    if not f then error("Cannot open " .. path) end
    local d = f:read("*a")
    f:close()

    local p = 1
    local function u8()  local v=d:byte(p); p=p+1; return v end
    local function u16() local a,b=d:byte(p,p+1); p=p+2; return a+b*256 end
    local function s16() local v=u16(); if v>=32768 then v=v-65536 end; return v end

    -- Header
    assert(d:sub(1,4) == "VREG", "Bad magic")
    p = 5
    local rx, rz = s16(), s16()
    local function u32() local a,b,c,e=d:byte(p,p+3); p=p+4; return a+b*256+c*65536+e*16777216 end
    local nCols = u32()

    -- Grid: grid[y] is a sub-table, grid[y][z*512+x] = bid
    local grid = {}
    local blockCount = 0

    for c = 1, nCols do
        local lx, lz = u16(), u16()
        local nRuns = u8()
        local key = lz * 512 + lx
        for r = 1, nRuns do
            local y, len, bid = u8(), u8(), u16()
            for dy = 0, len - 1 do
                local wy = y + dy
                if not grid[wy] then grid[wy] = {} end
                grid[wy][key] = bid
                blockCount = blockCount + 1
            end
        end
    end

    return {
        rx = rx, rz = rz,
        grid = grid,
        blockCount = blockCount,
        -- world-block origin of this region
        originX = rx * 512,
        originZ = rz * 512,
    }
end

----------------------------------------------------------------
-- Get block from a loaded region
-- wx, wy, wz = world block coordinates
----------------------------------------------------------------
function M.getBlock(region, wx, wy, wz)
    local lx = wx - region.originX
    local lz = wz - region.originZ
    if lx < 0 or lx >= 512 or lz < 0 or lz >= 512 then return 0 end
    local row = region.grid[wy]
    if not row then return 0 end
    return row[lz * 512 + lx] or 0
end

----------------------------------------------------------------
-- Face data for CustomGeometry
----------------------------------------------------------------
local FACES = {
    {nx=0,ny=1,nz=0,  v={{0,1,0},{1,1,0},{1,1,1},{0,1,1}}},    -- +Y
    {nx=0,ny=-1,nz=0, v={{0,0,1},{1,0,1},{1,0,0},{0,0,0}}},    -- -Y
    {nx=1,ny=0,nz=0,  v={{1,0,0},{1,1,0},{1,1,1},{1,0,1}}},    -- +X
    {nx=-1,ny=0,nz=0, v={{0,0,1},{0,1,1},{0,1,0},{0,0,0}}},    -- -X
    {nx=0,ny=0,nz=1,  v={{0,0,1},{1,0,1},{1,1,1},{0,1,1}}},    -- +Z
    {nx=0,ny=0,nz=-1, v={{1,0,0},{0,0,0},{0,1,0},{1,1,0}}},    -- -Z
}
local UVS = {{0,1},{1,1},{1,0},{0,0}}

----------------------------------------------------------------
-- Build one 16x16x16 chunk from a loaded region
-- cx,cy,cz = chunk index (in world-block / 16 units)
-- Returns: node, vertexCount
----------------------------------------------------------------
function M.buildChunk(scene, region, cx, cy, cz, material)
    -- Chunk world-block origin
    local bx0 = cx * 16
    local by0 = cy * 16
    local bz0 = cz * 16

    local node = scene:CreateChild("C_"..cx.."_"..cy.."_"..cz)
    node.position = Vector3(bx0 - region.originX, by0, bz0 - region.originZ)

    local geom = node:CreateComponent("CustomGeometry")
    geom:BeginGeometry(0, TRIANGLE_LIST)
    local vc = 0

    for ly = 0, 15 do
        local wy = by0 + ly
        local row = region.grid[wy]
        if row then
            for lz = 0, 15 do
                local wz = bz0 + lz
                local lzr = wz - region.originZ
                for lx = 0, 15 do
                    local wx = bx0 + lx
                    local lxr = wx - region.originX
                    if lxr >= 0 and lxr < 512 and lzr >= 0 and lzr < 512 then
                        local bid = row[lzr * 512 + lxr]
                        if bid then
                            for _, face in ipairs(FACES) do
                                -- Check neighbor
                                local nwy = wy + face.ny
                                local nwx = wx + face.nx
                                local nwz = wz + face.nz
                                local nlx = nwx - region.originX
                                local nlz = nwz - region.originZ
                                local nb = 0
                                if nlx >= 0 and nlx < 512 and nlz >= 0 and nlz < 512 then
                                    local nrow = region.grid[nwy]
                                    if nrow then nb = nrow[nlz * 512 + nlx] or 0 end
                                end
                                if nb == 0 then
                                    local v = face.v
                                    local nn = Vector3(face.nx, face.ny, face.nz)
                                    -- Triangle 1: v1,v2,v3
                                    geom:DefineVertex(Vector3(lx+v[1][1],ly+v[1][2],lz+v[1][3]))
                                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[1][1],UVS[1][2])); vc=vc+1
                                    geom:DefineVertex(Vector3(lx+v[2][1],ly+v[2][2],lz+v[2][3]))
                                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[2][1],UVS[2][2])); vc=vc+1
                                    geom:DefineVertex(Vector3(lx+v[3][1],ly+v[3][2],lz+v[3][3]))
                                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[3][1],UVS[3][2])); vc=vc+1
                                    -- Triangle 2: v1,v3,v4
                                    geom:DefineVertex(Vector3(lx+v[1][1],ly+v[1][2],lz+v[1][3]))
                                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[1][1],UVS[1][2])); vc=vc+1
                                    geom:DefineVertex(Vector3(lx+v[3][1],ly+v[3][2],lz+v[3][3]))
                                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[3][1],UVS[3][2])); vc=vc+1
                                    geom:DefineVertex(Vector3(lx+v[4][1],ly+v[4][2],lz+v[4][3]))
                                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[4][1],UVS[4][2])); vc=vc+1
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    geom:Commit()
    if vc > 0 then
        geom:SetMaterial(0, material)
    else
        node:Remove()
        return nil, 0
    end
    return node, vc
end

----------------------------------------------------------------
-- Build all chunks for a loaded region
----------------------------------------------------------------
function M.buildRegion(scene, region, material)
    local ox = region.originX
    local oz = region.originZ
    -- Chunk range for this region
    local cx0 = math.floor(ox / 16)
    local cz0 = math.floor(oz / 16)
    local cy0 = math.floor(M.minY / 16)
    local cy1 = math.floor(M.maxY / 16)

    local totalVerts = 0
    local chunkCount = 0
    for cy = cy0, cy1 do
        for cz = cz0, cz0 + 31 do
            for cx = cx0, cx0 + 31 do
                local node, vc = M.buildChunk(scene, region, cx, cy, cz, material)
                if vc and vc > 0 then
                    totalVerts = totalVerts + vc
                    chunkCount = chunkCount + 1
                end
            end
        end
    end
    return chunkCount, totalVerts
end

----------------------------------------------------------------
-- Load nearby regions based on player position
-- binDir: directory containing r_X_Z.bin files
-- px, pz: player world position (block coords)
-- radius: load regions within this many blocks
----------------------------------------------------------------
function M.loadNearby(scene, binDir, px, pz, radius, material)
    -- Which regions overlap the radius?
    local rRadius = math.ceil(radius / 512) + 1
    local prx = math.floor(px / 512)
    local prz = math.floor(pz / 512)

    local loaded = 0
    for _, ri in ipairs(M.regions) do
        if math.abs(ri.rx - prx) <= rRadius and math.abs(ri.rz - prz) <= rRadius then
            local key = ri.rx .. "_" .. ri.rz
            if not M._cache[key] then
                local path = binDir .. "/" .. ri.file
                print("Loading region: " .. ri.file)
                local region = M.loadRegion(path)
                M._cache[key] = region
                local chunks, verts = M.buildRegion(scene, region, material)
                print(string.format("  %d chunks, %d verts", chunks, verts))
                loaded = loaded + 1
            end
        end
    end
    return loaded
end

----------------------------------------------------------------
-- Unload distant regions (free memory)
----------------------------------------------------------------
function M.unloadFar(scene, px, pz, maxDist)
    local prx = math.floor(px / 512)
    local prz = math.floor(pz / 512)
    local rMax = math.ceil(maxDist / 512) + 1

    for key, region in pairs(M._cache) do
        if math.abs(region.rx - prx) > rMax or math.abs(region.rz - prz) > rMax then
            -- Remove scene nodes for this region
            local prefix = "C_"
            -- (caller should track and remove nodes; here we just free the grid)
            M._cache[key] = nil
            print("Unloaded region: " .. key)
        end
    end
end

return M
