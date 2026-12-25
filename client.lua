-- On foot: one look a second, nothing on the screen. At the wheel: six a second, and the page only hears of what changed.
-- Another fuel script: TriggerEvent('zex_fuel:onLevel', level), 0 to 100.
if Config.Enabled == false then return end

local ready, shown, fuel, behind = false, nil, nil, false
local FACTOR = Config.Unit == 'mph' and 2.23694 or 3.6

-- The two healths of the engine that light the icon. A value that means nothing: the usual one, said once in F8.
local function health(name, usual, most)
  local n = Config[name]
  if n == nil then return math.min(usual, most) end
  if type(n) == 'number' and n >= 0 and n <= most then return n end
  usual = math.min(usual, most)
  print(('^3zex_speedo: config.lua: %s = %s: write a number from 0 to %g. Used: %g.^7'):format(name, tostring(n), most, usual))
  return usual
end
local DAMAGED = health('EngineDamaged', 500, 1000)
local BROKEN = health('EngineBroken', 100, DAMAGED)

RegisterNUICallback('ready', function(_, answer)
  Config.Rounds = GetResourceState('zex_hud') == 'started'
  answer(Config)
  ready = true
  MinimapPlace(true)   -- a page that has just loaded knows no place yet
end)
AddEventHandler('zex_fuel:onLevel', function(n) fuel = n end)
AddEventHandler('zex:onInventoryOpen', function(open) behind = open == true end)

-- The prompts of zex_interact are in the same corner: they go above, by the height of what is drawn here.
local lifted
local function lift(on)
  if (Config.Position or 'bottom-right') ~= 'bottom-right' or lifted == on then return end
  lifted = on
  local size = math.max(30, math.min(200, tonumber(Config.Size) or 70))
  TriggerEvent('zex_interact:lift', on and size * 0.167 + 0.7 + (Config.Rounds and tonumber(Config.Above) or 0) or 0, 'zex_speedo')
end
AddEventHandler('zex_interact:ready', function() if lifted then lifted = nil lift(true) end end)
AddEventHandler('onClientResourceStop', function(name) if name == GetCurrentResourceName() then lift(false) end end)

local function show(d)
  local now = json.encode(d)
  if now == shown then return end
  shown = now
  SendNUIMessage(d)
end

local function engineOf(v)
  local now = GetVehicleEngineHealth(v)   -- 0 to 1000
  return now <= BROKEN and 'broken' or now <= DAMAGED and 'damaged' or 'good'
end

-- The top of the bar, read once for each vehicle, in metres per second.
local topOf, top
local function topSpeed(v)
  if topOf ~= v then
    local ok, own = pcall(GetVehicleEstimatedMaxSpeed, v)
    topOf, top = v, ok and type(own) == 'number' and own > 8 and own < 400 and own or (Config.BarMax or 220) / 3.6
  end
  return top
end

CreateThread(function()
  while true do
    local me = PlayerPedId()
    local v = ready and not behind and not IsPauseMenuActive() and not IsHudHidden() and GetVehiclePedIsIn(me, false) or 0
    if v ~= 0 and GetPedInVehicleSeat(v, -1) == me then
      local speed = GetEntitySpeed(v)
      show({ action = 'show', speed = math.floor(speed * FACTOR + 0.5), fuel = Config.Fuel and fuel or nil, engine = Config.Engine and engineOf(v) or nil,
        bar = Config.Bar ~= false and math.min(20, math.ceil(speed / topSpeed(v) * 20 - 0.3)) or nil })
      lift(true)
      Wait(160)
    else
      if v == 0 and GetVehiclePedIsIn(me, false) == 0 then fuel = nil end   -- the next vehicle has its own
      if ready then
        show({ action = 'hide' })
        local map = MinimapPlace()   -- read on foot, kept in the vehicle
        if map then SendNUIMessage(map) end
      end
      lift(false)
      Wait(1000)
    end
  end
end)
