--!strict
local Harness = require("./Harness")
local World = require("./World")

type Operations = { [string]: (...unknown) -> unknown }
export type Modules = { [string]: unknown }
export type Lib = {
	version: string,
	Api: Modules,
	Widgets: Modules,
	Combat: Operations,
	Events: Operations,
	Timing: Operations,
	Maybe: Operations,
	Result: Operations,
	Task: Operations,
}

export type Spec = (lib: Lib, t: Harness.T, world: World.World) -> ()

return nil
