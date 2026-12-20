if NoobgamConfigManager == nil then
    NoobgamConfigManager = {}
end

---@class BootstrapConfigPart
---@field type "msq"|"novice1"
---@field lvlThreshold? integer - whether to consider bootstrap done when reached specific level
---@field questThreshold? integer - whether to consider bootstrap done when quest is completed

---@class DynamicAccountConfig
---@field enabled boolean
---@field mode "Bootstrap"|"Ravana"|"Helper"
---@field skipCredits? boolean - destroy credit screens after 2.5 seconds; defaults to true
---@field circuitBreakers? boolean - recover Latty/profile/navigation stalls; defaults to false
---@field openJobCoffers? boolean - Bootstrap may open inventory gear coffers; off unless explicitly enabled
---@field soloUnsyncedTrials? boolean - override other routes for detected MSQ trials that allow unrestricted entry
---@field useDutyFinder? boolean - use Duty Finder for unsupported duties, or all story duties when helpers are disabled
---@field doNotUseHelpers? boolean - never publish or join multi-box helper clear requests
---@field useBlueQuestFilter? boolean - use Blue Quests instead of Aether Current quests in the Latty MSQ scope
---@field questLevelCap? integer - Questing level option; defaults to 10
---@field msqTrialOptOuts? table<string, boolean> - unsupported MSQ trials the user opted out of
---@field bootstrapConfig? (BootstrapConfigPart[]|nil)

local folder = GetLuaModsPath() .. "SimpleFFXIVBotting\\configs\\"

--- @type DynamicAccountConfig
local defaultConfig = {
    enabled = false,
    mode = "Bootstrap",
    skipCredits = true,
    circuitBreakers = false,
    openJobCoffers = false,
    soloUnsyncedTrials = false,
    useDutyFinder = false,
    doNotUseHelpers = false,
}

local function getStaticConfigPath()
    if not FolderExists(folder) then
        FolderCreate(folder)
    end
    return folder .. GetMinionAppUUID() .. ".json"
end

function NoobgamConfigManager.ReadConfig()
    local path = getStaticConfigPath()
    if not FileExists(path) then
        ---@diagnostic disable-next-line: param-type-mismatch
        FileWrite(path, json.encode(defaultConfig, { indent = 2 }))
        NoobgamConfigManager.Config = defaultConfig
        return defaultConfig
    end
    ---@diagnostic disable-next-line: param-type-mismatch
    NoobgamConfigManager.Config = json.decode(NoobgamUtils.ReadFile(path))
    if NoobgamConfigManager.Config.skipCredits == nil then
        NoobgamConfigManager.Config.skipCredits = true
    end
    if NoobgamConfigManager.Config.circuitBreakers == nil then
        NoobgamConfigManager.Config.circuitBreakers = false
    end

    return NoobgamConfigManager.Config
end

function NoobgamConfigManager.SaveConfig()
    local path = getStaticConfigPath()
    ---@diagnostic disable-next-line: param-type-mismatch
    FileWrite(path, json.encode(NoobgamConfigManager.Config, { indent = 2 }))
end

return NoobgamConfigManager