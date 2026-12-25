Config = {
  Enabled = true,              -- false: nothing at the wheel, another script can do it
  Unit = 'km/h',               -- 'km/h' or 'mph'
  Position = 'bottom-right',   -- 'bottom-right', 'bottom-left' or 'bottom-center'
  Size = 70,                   -- 100: big. 50: small
  Above = 0,                   -- room left under it, in % of the height. 6.4 when the rounds of zex_hud are in the 'corner'
  Bar = true,                  -- the bar under the speed: full at the top speed of the vehicle
  BarMax = 220,                -- its top when the vehicle does not tell its own, in km/h
  Fuel = true,                 -- shown if a fuel script gives it (zex_fuel)
  Engine = true,               -- an icon: orange when damaged, red when broken. Nothing when it is fine
  EngineDamaged = 500,         -- the icon is orange at this health of the engine or under it. 1000: new, 0: dead
  EngineBroken = 100,          -- red at this one or under it. Not above EngineDamaged
}
