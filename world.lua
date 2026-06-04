-- Sun City 2.0 — UrhoX Voxel Loader (compact binary)
-- world.bin: column-RLE binary, 31,523,360 bytes
-- 7,627,137 blocks, 329 types, 1,816,831 columns

local M = {}

M.blockMap = {[1]="acacia_leaves",[2]="acacia_log",[3]="acacia_planks",[4]="acacia_sapling",[5]="activator_rail",[6]="allium",[7]="anvil",[8]="azure_bluet",[9]="beacon",[10]="bedrock",[11]="birch_leaves",[12]="birch_log",[13]="birch_planks",[14]="birch_slab",[15]="birch_stairs",[16]="black_stained_glass",[17]="black_stained_glass_pane",[18]="black_wool",[19]="block_1",[20]="block_101",[21]="block_102",[22]="block_107",[23]="block_108",[24]="block_109",[25]="block_11",[26]="block_110",[27]="block_112",[28]="block_113",[29]="block_114",[30]="block_117",[31]="block_118",[32]="block_12",[33]="block_123",[34]="block_124",[35]="block_125",[36]="block_126",[37]="block_129",[38]="block_13",[39]="block_130",[40]="block_131",[41]="block_132",[42]="block_133",[43]="block_134",[44]="block_135",[45]="block_136",[46]="block_139",[47]="block_140",[48]="block_141",[49]="block_142",[50]="block_144",[51]="block_147",[52]="block_148",[53]="block_149",[54]="block_152",[55]="block_153",[56]="block_154",[57]="block_155",[58]="block_156",[59]="block_159",[60]="block_160",[61]="block_161",[62]="block_162",[63]="block_163",[64]="block_17",[65]="block_171",[66]="block_174",[67]="block_175",[68]="block_18",[69]="block_19",[70]="block_2",[71]="block_20",[72]="block_22",[73]="block_23",[74]="block_237",[75]="block_24",[76]="block_26",[77]="block_29",[78]="block_3",[79]="block_30",[80]="block_31",[81]="block_33",[82]="block_34",[83]="block_35",[84]="block_37",[85]="block_38",[86]="block_4",[87]="block_42",[88]="block_43",[89]="block_44",[90]="block_45",[91]="block_46",[92]="block_47",[93]="block_5",[94]="block_50",[95]="block_51",[96]="block_52",[97]="block_53",[98]="block_54",[99]="block_56",[100]="block_58",[101]="block_59",[102]="block_6",[103]="block_60",[104]="block_61",[105]="block_63",[106]="block_64",[107]="block_65",[108]="block_67",[109]="block_68",[110]="block_69",[111]="block_7",[112]="block_70",[113]="block_71",[114]="block_72",[115]="block_73",[116]="block_76",[117]="block_77",[118]="block_79",[119]="block_80",[120]="block_85",[121]="block_87",[122]="block_88",[123]="block_89",[124]="block_9",[125]="block_95",[126]="block_96",[127]="block_97",[128]="block_98",[129]="blue_orchid",[130]="blue_stained_glass",[131]="blue_wool",[132]="bookshelf",[133]="brewing_stand",[134]="brick_slab",[135]="bricks",[136]="brown_carpet",[137]="brown_mushroom",[138]="brown_stained_glass",[139]="brown_stained_glass_pane",[140]="brown_terracotta",[141]="brown_wool",[142]="cake",[143]="cauldron",[144]="chest",[145]="chiseled_quartz_block",[146]="chiseled_sandstone",[147]="clay",[148]="coal_block",[149]="cobblestone_slab",[150]="cobblestone_stairs",[151]="cobblestone_wall",[152]="cobweb",[153]="cocoa",[154]="command_block",[155]="crafting_table",[156]="creeper_wall_head",[157]="cut_sandstone",[158]="cyan_stained_glass",[159]="cyan_stained_glass_pane",[160]="cyan_terracotta",[161]="cyan_wool",[162]="damaged_anvil",[163]="dandelion",[164]="dark_oak_log",[165]="dark_oak_sapling",[166]="dark_oak_slab",[167]="dark_oak_stairs",[168]="daylight_detector",[169]="dead_bush",[170]="detector_rail",[171]="diamond_block",[172]="dirt",[173]="dispenser",[174]="emerald_block",[175]="enchanting_table",[176]="end_portal_frame",[177]="end_stone",[178]="ender_chest",[179]="farmland",[180]="fern",[181]="fire",[182]="flower_pot",[183]="furnace",[184]="glass",[185]="glass_pane",[186]="glowstone",[187]="gold_block",[188]="grass",[189]="grass_block",[190]="gravel",[191]="gray_stained_glass",[192]="gray_stained_glass_pane",[193]="gray_terracotta",[194]="gray_wool",[195]="green_stained_glass",[196]="green_terracotta",[197]="green_wool",[198]="heavy_weighted_pressure_plate",[199]="hopper",[200]="iron_bars",[201]="iron_block",[202]="iron_door",[203]="iron_ore",[204]="jukebox",[205]="jungle_leaves",[206]="jungle_log",[207]="jungle_planks",[208]="jungle_slab",[209]="jungle_stairs",[210]="ladder",[211]="lapis_block",[212]="large_fern",[213]="lava",[214]="lever",[215]="light_blue_stained_glass",[216]="light_blue_stained_glass_pane",[217]="light_blue_terracotta",[218]="light_blue_wool",[219]="light_gray_carpet",[220]="light_gray_stained_glass",[221]="light_gray_stained_glass_pane",[222]="light_gray_terracotta",[223]="light_gray_wool",[224]="lilac",[225]="lily_pad",[226]="lime_terracotta",[227]="lime_wool",[228]="mossy_cobblestone_wall",[229]="mycelium",[230]="nether_brick_fence",[231]="nether_brick_slab",[232]="nether_brick_stairs",[233]="nether_bricks",[234]="nether_quartz_ore",[235]="netherrack",[236]="oak_button",[237]="oak_door",[238]="oak_fence",[239]="oak_fence_gate",[240]="oak_leaves",[241]="oak_log",[242]="oak_planks",[243]="oak_pressure_plate",[244]="oak_sapling",[245]="oak_sign",[246]="oak_slab",[247]="oak_stairs",[248]="oak_trapdoor",[249]="oak_wall_sign",[250]="obsidian",[251]="orange_terracotta",[252]="orange_tulip",[253]="orange_wool",[254]="oxeye_daisy",[255]="packed_ice",[256]="peony",[257]="pink_terracotta",[258]="pink_tulip",[259]="pink_wool",[260]="piston",[261]="piston_head",[262]="player_head",[263]="player_wall_head",[264]="poppy",[265]="potted_cactus",[266]="powered_rail",[267]="quartz_block",[268]="quartz_pillar",[269]="quartz_slab",[270]="quartz_stairs",[271]="rail",[272]="red_bed",[273]="red_carpet",[274]="red_mushroom",[275]="red_sand",[276]="red_stained_glass_pane",[277]="red_terracotta",[278]="red_tulip",[279]="red_wool",[280]="redstone_block",[281]="redstone_lamp",[282]="redstone_torch",[283]="redstone_wall_torch",[284]="redstone_wire",[285]="rose_bush",[286]="sand",[287]="sandstone",[288]="sandstone_slab",[289]="sandstone_stairs",[290]="skeleton_skull",[291]="skeleton_wall_skull",[292]="smooth_stone_slab",[293]="snow",[294]="snow_block",[295]="soul_sand",[296]="sponge",[297]="spruce_leaves",[298]="spruce_log",[299]="spruce_planks",[300]="spruce_sapling",[301]="spruce_slab",[302]="spruce_stairs",[303]="sticky_piston",[304]="stone",[305]="stone_brick_slab",[306]="stone_brick_stairs",[307]="stone_bricks",[308]="stone_button",[309]="stone_pressure_plate",[310]="terracotta",[311]="torch",[312]="trapped_chest",[313]="tripwire",[314]="tripwire_hook",[315]="vine",[316]="wall_torch",[317]="water",[318]="water_cauldron",[319]="wheat",[320]="white_stained_glass",[321]="white_stained_glass_pane",[322]="white_terracotta",[323]="white_tulip",[324]="white_wool",[325]="wither_skeleton_wall_skull",[326]="yellow_stained_glass_pane",[327]="yellow_terracotta",[328]="yellow_wool",[329]="zombie_wall_head"}

-- Read world.bin and return a block grid (sparse table)
-- grid[y*W*L + z*W + x] = blockID
function M.loadBin(path)
    local f = io.open(path, "rb")
    if not f then error("Cannot open " .. path) end
    local d = f:read("*a")
    f:close()

    local p = 1
    local function u8() local v = d:byte(p); p=p+1; return v end
    local function u16() local a,b=d:byte(p,p+1); p=p+2; return a+b*256 end
    local function s16() local v=u16(); if v>=32768 then v=v-65536 end; return v end
    local function u32() local a,b,c,e=d:byte(p,p+3); p=p+4; return a+b*256+c*65536+e*16777216 end

    -- Header
    assert(d:sub(1,4)=="VOXL","Bad magic")
    p=5
    local W,H,L = u16(),u16(),u16()
    local ox,oy,oz = s16(),s16(),s16()
    local nTypes = u16()

    -- Skip block names (already in M.blockMap)
    for i=1,nTypes do
        local nl=u8(); p=p+nl
    end

    local nCols = u32()

    -- Read columns into sparse grid
    local grid = {}
    local count = 0
    for c=1,nCols do
        local x,z = u16(),u16()
        local nRuns = u8()
        for r=1,nRuns do
            local y,len,bid = u8(),u8(),u16()
            for dy=0,len-1 do
                local wy = y+dy
                local key = wy*W*L + z*W + x
                grid[key] = bid
                count = count+1
            end
        end
    end

    return {
        grid=grid, W=W, H=H, L=L,
        ox=ox, oy=oy, oz=oz,
        count=count
    }
end

-- Faces for CustomGeometry
local FACES = {
    {0,1,0,  0,1,0, 1,1,0, 1,1,1, 0,1,1},   -- +Y
    {0,-1,0, 0,0,1, 1,0,1, 1,0,0, 0,0,0},   -- -Y
    {1,0,0,  1,0,0, 1,1,0, 1,1,1, 1,0,1},   -- +X
    {-1,0,0, 0,0,1, 0,1,1, 0,1,0, 0,0,0},   -- -X
    {0,0,1,  0,0,1, 1,0,1, 1,1,1, 0,1,1},   -- +Z
    {0,0,-1, 1,0,0, 0,0,0, 0,1,0, 1,1,0},   -- -Z
}
local UVS = {0,1, 1,1, 1,0, 0,0}

-- Build one 16x16x16 chunk mesh
function M.buildChunk(scene, world, cx, cy, cz, material)
    local W,L = world.W, world.L
    local grid = world.grid
    local ox,oy,oz = cx*16, cy*16, cz*16

    local node = scene:CreateChild("C_"..cx.."_"..cy.."_"..cz)
    node.position = Vector3(ox, oy, oz)
    local geom = node:CreateComponent("CustomGeometry")
    geom:BeginGeometry(0, TRIANGLE_LIST)
    local vc = 0

    for ly=0,15 do for lz=0,15 do for lx=0,15 do
        local gy,gz,gx = oy+ly, oz+lz, ox+lx
        local bid = grid[gy*W*L + gz*W + gx]
        if bid then
            for _,face in ipairs(FACES) do
                local nx,ny,nz = gx+face[1], gy+face[2], gz+face[3]
                if not grid[ny*W*L + nz*W + nx] then
                    local v=face
                    -- tri 1: v4,v5,v6 / v7,v8,v9 / v10,v11,v12
                    for _,i in ipairs({4,1, 7,3, 10,5}) do end
                    -- emit 2 triangles
                    local x1,y1,z1=v[4],v[5],v[6]
                    local x2,y2,z2=v[7],v[8],v[9]
                    local x3,y3,z3=v[10],v[11],v[12]
                    local x4,y4,z4=v[13],v[14],v[15]
                    local nn=Vector3(face[1],face[2],face[3])
                    -- tri 1
                    geom:DefineVertex(Vector3(lx+x1,ly+y1,lz+z1))
                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[1],UVS[2])); vc=vc+1
                    geom:DefineVertex(Vector3(lx+x2,ly+y2,lz+z2))
                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[3],UVS[4])); vc=vc+1
                    geom:DefineVertex(Vector3(lx+x3,ly+y3,lz+z3))
                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[5],UVS[6])); vc=vc+1
                    -- tri 2
                    geom:DefineVertex(Vector3(lx+x1,ly+y1,lz+z1))
                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[1],UVS[2])); vc=vc+1
                    geom:DefineVertex(Vector3(lx+x3,ly+y3,lz+z3))
                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[5],UVS[6])); vc=vc+1
                    geom:DefineVertex(Vector3(lx+x4,ly+y4,lz+z4))
                    geom:DefineNormal(nn); geom:DefineTexCoord(Vector2(UVS[7],UVS[8])); vc=vc+1
                end
            end
        end
    end end end

    geom:Commit()
    if vc>0 then
        geom:SetMaterial(0, material)
    else
        node:Remove()
        return nil, 0
    end
    return node, vc
end

-- Load entire world: read binary, build all chunk meshes
function M.loadWorld(scene, binPath, material)
    local world = M.loadBin(binPath)
    local W,H,L = world.W, world.H, world.L
    local cX = math.ceil(W/16)
    local cY = math.ceil(H/16)
    local cZ = math.ceil(L/16)
    print(string.format("World %dx%dx%d, chunks %dx%dx%d", W,H,L, cX,cY,cZ))

    local total = 0
    for cy=0,cY-1 do for cz=0,cZ-1 do for cx=0,cX-1 do
        local node, vc = M.buildChunk(scene, world, cx, cy, cz, material)
        if vc then total = total + vc end
    end end end

    print(string.format("Done: %d vertices", total))
    return world
end

return M
