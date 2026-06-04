-- UrhoX Voxel World Loader
-- Loads chunk data and builds CustomGeometry meshes
--
-- Usage:
--   local loader = require("voxel_loader")
--   loader.loadWorld(scene, "path/to/world_meta", material)

local M = {}

-- Face definitions: {normal, vertices (4 corners)}
local FACES = {
    -- +Y (top)
    {normal = {0,1,0}, verts = {{0,1,0},{1,1,0},{1,1,1},{0,1,1}}},
    -- -Y (bottom)
    {normal = {0,-1,0}, verts = {{0,0,1},{1,0,1},{1,0,0},{0,0,0}}},
    -- +X (right)
    {normal = {1,0,0}, verts = {{1,0,0},{1,1,0},{1,1,1},{1,0,1}}},
    -- -X (left)
    {normal = {-1,0,0}, verts = {{0,0,1},{0,1,1},{0,1,0},{0,0,0}}},
    -- +Z (front)
    {normal = {0,0,1}, verts = {{0,0,1},{1,0,1},{1,1,1},{0,1,1}}},
    -- -Z (back)
    {normal = {0,0,-1}, verts = {{1,0,0},{0,0,0},{0,1,0},{1,1,0}}},
}

-- UV coords for a face (full tile)
local FACE_UVS = {{0,1},{1,1},{1,0},{0,0}}

-- Get block from chunk data
local function getBlock(blocks, x, y, z, size)
    if x < 0 or x >= size or y < 0 or y >= size or z < 0 or z >= size then
        return 0
    end
    return blocks[y * size * size + z * size + x + 1] or 0
end

-- Build mesh for a single chunk
function M.buildChunkMesh(scene, chunkData, material)
    local node = scene:CreateChild("Chunk_" .. chunkData.chunkX .. "_" .. chunkData.chunkY .. "_" .. chunkData.chunkZ)
    node.position = Vector3(chunkData.offsetX, chunkData.offsetY, chunkData.offsetZ)

    local geom = node:CreateComponent("CustomGeometry")
    geom:BeginGeometry(0, TRIANGLE_LIST)

    local size = chunkData.size
    local blocks = chunkData.blocks
    local vertCount = 0

    for y = 0, size - 1 do
        for z = 0, size - 1 do
            for x = 0, size - 1 do
                local blockID = getBlock(blocks, x, y, z, size)
                if blockID ~= 0 then
                    for _, face in ipairs(FACES) do
                        local nx = x + face.normal[1]
                        local ny = y + face.normal[2]
                        local nz = z + face.normal[3]
                        local neighbor = getBlock(blocks, nx, ny, nz, size)

                        if neighbor == 0 then
                            local v = face.verts
                            local n = face.normal
                            for _, idx in ipairs({1, 2, 3}) do
                                geom:DefineVertex(Vector3(x + v[idx][1], y + v[idx][2], z + v[idx][3]))
                                geom:DefineNormal(Vector3(n[1], n[2], n[3]))
                                geom:DefineTexCoord(Vector2(FACE_UVS[idx][1], FACE_UVS[idx][2]))
                                vertCount = vertCount + 1
                            end
                            for _, idx in ipairs({1, 3, 4}) do
                                geom:DefineVertex(Vector3(x + v[idx][1], y + v[idx][2], z + v[idx][3]))
                                geom:DefineNormal(Vector3(n[1], n[2], n[3]))
                                geom:DefineTexCoord(Vector2(FACE_UVS[idx][1], FACE_UVS[idx][2]))
                                vertCount = vertCount + 1
                            end
                        end
                    end
                end
            end
        end
    end

    geom:Commit()

    if vertCount > 0 then
        geom:SetMaterial(0, material)
        local shape = node:CreateComponent("CollisionShape")
        shape:SetCustomTriangleMesh(geom)
        local body = node:CreateComponent("RigidBody")
        body.mass = 0
    end

    return node, vertCount
end

-- Load entire world
function M.loadWorld(scene, metaPath, material)
    local meta = require(metaPath)
    print(string.format("Loading world: %dx%dx%d, %d chunks",
        meta.width, meta.height, meta.length, meta.totalChunks))

    local totalVerts = 0
    for _, chunkInfo in ipairs(meta.chunks) do
        local chunkPath = metaPath:gsub("world_meta$", "") .. chunkInfo.file
        local chunkData = require(chunkPath)
        local node, verts = M.buildChunkMesh(scene, chunkData, material)
        totalVerts = totalVerts + verts
    end

    print(string.format("World loaded: %d total vertices", totalVerts))
    return meta
end

return M
