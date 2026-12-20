local addonName, ns = ...

-- Tylesser - Raid Ready (2026-12-10): what Raid.lua, RaidNotes.lua and RaidWindow.lua (the same files as Codex's
-- Modules/Raid) need from their host. Settings and data in RaidReadyDB (account-wide: every character's lockouts,
-- results and notes): RaidReadyDB.settings, RaidReadyDB.data, RaidReadyDB.panelScale. Starts at PLAYER_LOGIN, unless
-- Codex runs its own Raids module (then Codex does the job and this addon only opens Codex's window).

local T = ns.T
local C = {}
ns.raid = C

ns.TITLE = "Tylesser - Raid Ready"
ns.PREFIX = T.Prefix("Raid Ready")
C.BRAND = "Raid Ready"
C.COMMAND = "/raidready"
C.FRAME = "RaidReady" -- the window RaidReadyWindow, the note RaidReadyNote, the editor RaidReadyEditor

local SETTINGS = { door = true, results = true, notes = true, accept = true, share = true, runs = true, hourLine = true,
  runPanel = true }

local function DB()
  if type(RaidReadyDB) ~= "table" then
    RaidReadyDB = {}
  end
  return RaidReadyDB
end

function C.Settings()
  local db = DB()
  db.settings = type(db.settings) == "table" and db.settings or {}
  for key, value in pairs(SETTINGS) do
    if db.settings[key] == nil then
      db.settings[key] = value
    end
  end
  return db.settings
end

function C.Data()
  local db = DB()
  db.data = type(db.data) == "table" and db.data or {}
  return db.data
end

function C.Say(text)
  print(ns.PREFIX .. text)
end

function C.Scalable(frame, id, opts)
  local db = DB()
  if type(db.panelScale) ~= "table" then
    db.panelScale = {}
  end
  return T.Scalable(frame, id, db.panelScale, opts)
end

-- The look: Tylesser.lua's widgets in the shared theme (T.GOLD and the other colour tables follow it).
local COLORS = {
  text = function() return T.PARCHMENT end,
  muted = function() return T.MUTED end,
  bright = function() return { 1, 1, 1 } end,
  accent = function() return T.GOLD end,
  good = function() return { 0.45, 0.85, 0.45 } end,
  warn = function() return { 1, 0.78, 0.3 } end,
  bad = function() return { 1, 0.4, 0.35 } end,
}

function C.Color(key)
  local color = (COLORS[key] or COLORS.text)()
  return color[1], color[2], color[3]
end

function C.Panel(frame)
  T.Stone(frame, 0)
end

function C.Inset(frame)
  local fill = frame:CreateTexture(nil, "BACKGROUND")
  fill:SetAllPoints()
  fill:SetColorTexture(0.04, 0.035, 0.05, 0.85)
  T.Outline(frame, 0, T.BRONZE, 1)
end

function C.Heading(parent, text, size)
  local heading = parent:CreateFontString(nil, "OVERLAY")
  T.Font(heading, size or 15, T.GOLD)
  heading:SetTextColor(T.GOLD[1], T.GOLD[2], T.GOLD[3])
  heading:SetText(text or "")
  heading:SetJustifyH("LEFT")
  return heading
end

function C.Text(parent, size, color)
  local text = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  local font = GameFontHighlight and GameFontHighlight.GetFont and GameFontHighlight:GetFont()
  if font then
    text:SetFont(font, size or 12, "")
  end
  text:SetTextColor(C.Color(color or "text"))
  text:SetJustifyH("LEFT")
  return text
end

function C.Button(parent, width, height, text)
  return T.Button(parent, width, height, text)
end

function C.CloseButton(parent)
  local button = T.CloseButton(parent)
  button:SetScript("OnClick", function()
    parent:Hide()
  end)
  return button
end

function C.OpenOptions()
  if ns.OpenOptions then
    ns.OpenOptions()
  end
end

-- Codex's own Raids module, when it runs, does the job: two copies would print every line twice.
function C.CodexRuns()
  local codex = _G.TylesserCodex
  if type(codex) ~= "table" or type(codex.RaidModuleOn) ~= "function" then
    return false
  end
  local ok, on = pcall(codex.RaidModuleOn)
  return ok and on == true
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function()
  if not C.CodexRuns() then
    C.Start()
  end
end)
