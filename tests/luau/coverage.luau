local luau = require("@lune/luau")

local SOURCE = table.concat({
	"local function pick(flag)",
	"\tif flag then",
	"\t\treturn 1",
	"\tend",
	"\treturn 2",
	"end",
	"local function unused()",
	"\treturn 3",
	"end",
	"return pick(true)",
}, "\n")

assert(type(luau.coverage) == "function", "expected `luau.coverage` to be a function")

local function findFunction(functions, name)
	for _, fn in functions do
		if fn.name == name then
			return fn
		end
	end
	error(`expected coverage to hold a function named '{name}'`)
end

local chunk = luau.load(luau.compile(SOURCE, { coverageLevel = 1 }))

local before = luau.coverage(chunk)
assert(#before == 3, "expected one entry for the chunk and one for each function inside it")
assert(before[1].depth == 0, "expected the first entry to be the chunk itself")
assert(before[1].name == nil, "expected the chunk itself to have no name")
assert(findFunction(before, "pick").hits[3] == 0, "expected no hits before the chunk has run")

assert(chunk() == 1, "expected the chunk to return the result of 'pick'")

local after = luau.coverage(chunk)
local pick = findFunction(after, "pick")
local unused = findFunction(after, "unused")

assert(pick.line == 1, "expected 'pick' to be defined on line 1")
assert(pick.depth == 1, "expected 'pick' to have a depth of 1")
assert(pick.hits[2] == 1, "expected the condition on line 2 to have run once")
assert(pick.hits[3] == 1, "expected the taken branch on line 3 to have run once")
assert(pick.hits[5] == 0, "expected the line after the taken branch to not have run")
assert(pick.hits[4] == nil, "expected a line that can not run to be absent")

assert(unused.line == 7, "expected 'unused' to be defined on line 7")
assert(unused.hits[8] == 0, "expected a function that was never called to have no hits")

assert(after[1].hits[10] == 1, "expected the last line of the chunk to have run once")

local uncovered = luau.load(luau.compile(SOURCE))
uncovered()
for _, fn in luau.coverage(uncovered) do
	for line, count in fn.hits do
		assert(count == 0, `expected no hits without a coverage level, got {count} on line {line}`)
	end
end

local success = pcall(luau.coverage, print)
assert(not success, "expected `luau.coverage` to error for a function that isn't a Luau function")
