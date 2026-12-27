# zex_speedo

The speed, the fuel and the engine, at the wheel only. Nothing on foot. It needs nothing else, and is made to be replaced: remove its line of `server.cfg` and put yours.

A resource for [ZexM](https://getzexm.com) servers. Version `1.1.2`, the one that comes with ZexM 0.4.6. It is public and you can modify it: see [the license](#license). What changed: [CHANGELOG](CHANGELOG.md).

> [!WARNING]
> The ZEX resources are still in beta. Names and settings can change between two versions.

| | |
|---|---|
| Needs | a ZexM server |
| Works better with | [`zex_fuel`](https://github.com/getsixm/zex_fuel) |
| Documentation | [getzexm.com/docs/zex/fuel](https://getzexm.com/docs/zex/fuel/) |

## Install

A server created with the ZexM launcher already has this resource. To add it to another server, or to take this version:

1. Stop the server. If it already has a folder `zex_speedo`, keep a copy: your changes would be lost.
2. Put this repository in the `resources` folder of the server. The folder must be named exactly `zex_speedo`: in the ZIP of GitHub, it is `zex_speedo-main`, rename it.
3. In `server.cfg`:

```cfg
ensure zex_speedo
```

4. Start the server.

## How it works

| `config.lua` | |
|---|---|
| `Enabled` | `false`: nothing at the wheel |
| `Unit` | `'km/h'` or `'mph'` |
| `Position`, `Above`, `Size` | the corner, the room under it, the size (100 is big) |
| `Bar`, `BarMax` | the bar, and its top when the vehicle does not tell its own |
| `Fuel`, `Engine` | the fuel level and the engine icon |
| `EngineDamaged`, `EngineBroken` | the icon is orange at 500 or under, red at 100 or under |

It stands on the bottom line of the minimap, with the same margin, and the prompts of `zex_interact` go above it.

The bar is full at the top speed of the vehicle; its last quarter is red. It is not the engine speed: ZexM does not give it yet. The fuel comes from `zex_fuel`; another fuel script only has to send it, in the client: `TriggerEvent('zex_fuel:onLevel', 75)`.

## The engine

The icon reads `GetVehicleEngineHealth(vehicle)`, the health of the engine in the game: 1000 when it is new, 0 when it is dead. Above `EngineDamaged`, there is no icon. The game changes it when the vehicle is damaged. A script can too, in the client of the player who drives:

```lua
local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
SetVehicleEngineHealth(vehicle, 300.0)    -- orange
SetVehicleEngineHealth(vehicle, 1000.0)   -- as new: no icon
```

From the server, it is `ZexM.SetVehicleEngineHealth(id, 0.3)`: from 0 to 1 there, not to 1000.

No icon at all: `Engine = false` in `config.lua`. The number is not changed by it.

On foot it looks once a second; at the wheel, six times, and the page only receives what changed. Not seen in the game yet.

## Report a problem

Open an issue with the version of ZexM, what you did and what the console says. Issues are public: never paste your `server.cfg`, a password, an IP address or the license of a player.

## License

Public and modifiable: you may use this resource and change it for your own servers. You may not redistribute or sell it, even modified. The files that your server sends to the players who join it do not count as redistribution. The whole text: [LICENSE](LICENSE). The fonts have their own license, next to them.

The framework, `zexframework` and `zex_sql`, is under another license, MIT: [github.com/getsixm/zex](https://github.com/getsixm/zex).

ZexM is not affiliated with Rockstar Games or Take-Two Interactive.
