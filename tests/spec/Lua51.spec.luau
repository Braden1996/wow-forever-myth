--!strict
local fs = require("@lune/fs")

local Bundle = require("../../packages/runtimes/cli/src/Bundle")
local Lib = require("../../packages/runtimes/cli/src/testing/Lib")
local Lua51 = require("../../packages/runtimes/cli/src/testing/Lua51")

local spec: Lib.Spec = function(_lib, t, _world)
	t.test("lua51: the shipped bundle has no table iteration without an iterator", function()
		t.equal(Lua51.generalisedIterations(fs.readFile(Bundle.output)), {}, "offending lines")
	end)
	t.test("lua51: generalised iteration over a table is found", function()
		t.equal(Lua51.generalisedIterations("local x = 1\nfor _, v in values do\nend\n"), { 2 })
		t.equal(Lua51.generalisedIterations("\tfor key, value in self.byKey do"), { 1 })
	end)
	t.test("lua51: iterator calls and explicit iterator triples are allowed", function()
		local source = table.concat({
			"for _, v in ipairs(values) do",
			"for k, v in pairs(t) do",
			"for _, waiter in ipairs(waiters)do",
			"for k, v in next, t do",
			"for word in string.gmatch(s, '%a+') do",
			"for i = 1, 10 do",
		}, "\n")
		t.equal(Lua51.generalisedIterations(source), {})
	end)
end

return spec
