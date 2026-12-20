local addonName, ns = ...
local L = ns.L

-- Tylesser - Raid Ready: the options page (Tylesser's settings window), the addon compartment entry and /raidready.
-- The same choices as Codex's Raids section (Codex/Modules/Raid/Page.lua).

local T = ns.T
local C = ns.raid

local WIDTH = 560
local panel, view

local PARTS = {
  { key = "door", label = L["A line at the raid's door"],
    info = L["When you come into one of the raids: whether you are saved there this week and how many bosses are down, and in Onyxia's Lair your fire resistance."] },
  { key = "results", label = L["Your numbers after each boss"],
    info = L["After a boss dies, one chat line with your damage (or healing) per second from the game's damage meter, against last week's or your best."] },
  { key = "notes", label = L["Show boss notes when the fight starts"],
    info = L["Your note for a boss shows in a small box when it is pulled and goes away after the fight; a raid's note shows when you come in. Drag the box to move it."] },
  { key = "share", label = L["Share your raid status with the group"],
    info = L["When the leader asks (Raid check) or at a ready check, your attunement, lockouts, gear durability, fire resistance, flask and food go to the group's Raid Ready and Codex users."] },
  { key = "accept", label = L["Take notes the raid leader sends"],
    info = L["The group's leader and assistants can send their notes to everyone with Codex or Raid Ready. They show under your own."] },
  { key = "runs", label = L["Record dungeon and raid runs"],
    info = L["Every dungeon or raid you go into: time inside, deaths, XP, money, bosses and your loot, in the window's Runs tab with best and average times."] },
  { key = "hourLine", label = L["Instances this hour in chat"],
    info = L["When you go into a new instance, one chat line with how many new instances your characters entered in the last hour and when the oldest leaves the count."] },
  { key = "runPanel", label = L["Show the run panel inside"],
    info = L["A small panel with the run's time, bosses, deaths, XP and money while you are in a dungeon or raid. Drag to move, Alt-drag a corner to resize; its close button hides it for that run."] },
}

local function Label(parent, text, small)
  local label = parent:CreateFontString(nil, "OVERLAY", small and "GameFontHighlightSmall" or "GameFontNormal")
  label:SetText(text or "")
  label:SetJustifyH("LEFT")
  return label
end

local function Refresh()
  if not view then
    return
  end
  if C.CodexRuns() then
    view.status:SetText(L["Codex's Raids module does this job now; Raid Ready waits."])
  else
    view.status:SetText(C.started and C.StatusText() or "")
  end
  local settings = C.Settings()
  for _, part in ipairs(PARTS) do
    view.checks[part.key]:SetChecked(settings[part.key] and true or false)
  end
end
ns.RefreshOptions = Refresh

local function Build()
  view = {}
  local content = CreateFrame("Frame", nil, panel)
  content:SetPoint("TOPLEFT", panel, "TOPLEFT", 24, T.OPTIONS_TOP)
  content:SetSize(WIDTH, 600)
  view.status = Label(content, "", true)
  view.status:SetTextColor(T.MUTED[1], T.MUTED[2], T.MUTED[3])
  view.status:SetPoint("TOPLEFT", 0, 0)
  view.status:SetWidth(WIDTH)
  local about = Label(content, L["The raid window lists every character's lockouts for The Barrow Deeps, Hyjal Summit and Onyxia's Lair, how far each is in Onyxia's attunement, your numbers per boss this week and last, and your boss notes. Open it here or with /raidready."], true)
  about:SetPoint("TOPLEFT", view.status, "BOTTOMLEFT", 0, -10)
  about:SetWidth(WIDTH)
  about:SetWordWrap(true)
  view.open = T.Button(content, 200, 24, L["Open the raid window"])
  view.open:SetPoint("TOPLEFT", about, "BOTTOMLEFT", 0, -12)
  view.open:SetScript("OnClick", function()
    ns.ShowWindow()
  end)
  view.checks = {}
  local anchor = view.open
  for index, part in ipairs(PARTS) do
    local check = T.Check(content, part.label)
    check:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", index == 1 and 0 or -26, index == 1 and -16 or -8)
    check:SetScript("OnClick", function(self)
      C.Settings()[part.key] = self:GetChecked() and true or false
      if C.started and C.CheckRun and (part.key == "runs" or part.key == "runPanel") then
        C.CheckRun(true) -- starts, ends or shows the run now, not at the next zone change
      end
      Refresh()
    end)
    local info = Label(content, part.info, true)
    info:SetTextColor(T.MUTED[1], T.MUTED[2], T.MUTED[3])
    info:SetPoint("TOPLEFT", check, "BOTTOMLEFT", 26, 0)
    info:SetWidth(WIDTH - 30)
    info:SetWordWrap(true)
    view.checks[part.key] = check
    anchor = info -- (the next switch under this one's text, however many lines it takes)
  end
  Refresh()
end

local function CreateOptions()
  panel = CreateFrame("Frame")
  T.OptionsPage(panel, "Raid Ready",
    L["Every character's raid lockouts and Onyxia attunement, your numbers per boss against last week, and boss notes that show at the pull."])
  panel:SetScript("OnShow", function()
    if not view then
      Build()
    end
    Refresh()
  end)
  ns.optionsCategory = ns.T.RegisterOptions(panel, ns.TITLE)
  ns.panel = panel
end

function ns.OpenOptions()
  ns.T.OpenOptions(ns.optionsCategory)
end

-- The window, or Codex's while Codex runs the job.
function ns.ShowWindow()
  if C.CodexRuns() then
    local codex = _G.TylesserCodex
    if type(codex.ShowRaidWindow) == "function" then
      pcall(codex.ShowRaidWindow)
    end
    return
  end
  if C.started then
    C.ToggleWindow()
  end
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function()
  CreateOptions()
  T.AddCompartment({ text = ns.TITLE, onClick = ns.ShowWindow,
    tooltip = { L["Click: the raid window with all your characters."], L["/raidready options: the options."] } })
end)

SLASH_TYLESSERRAIDREADY1 = "/raidready"
SLASH_TYLESSERRAIDREADY2 = "/rready"
SlashCmdList.TYLESSERRAIDREADY = function(msg)
  local text = strtrim(msg or "")
  local command = text:lower()
  if command == "" then
    ns.ShowWindow()
  elseif command == "options" then
    ns.OpenOptions()
  elseif command == "feedback" then
    T.ShowFeedback()
  elseif command == "status" then
    C.Say(C.started and C.StatusText() or L["Codex's Raids module does this job now; Raid Ready waits."])
  elseif C.started and C.Command(text) then
    return
  else
    C.Say(L["/raidready opens the raid window. /raidready pull [seconds], break [minutes], check, bags, wish, runs, want <item link>, options, status, feedback."])
  end
end
