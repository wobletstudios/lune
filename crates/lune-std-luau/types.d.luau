--[=[
	@interface CompileOptions
	@within Luau

	The options passed to the luau compiler while compiling bytecode.

	This is a dictionary that may contain one or more of the following values:

	* `optimizationLevel` - Sets the compiler option "optimizationLevel". Defaults to `1`.
	* `coverageLevel` - Sets the compiler option "coverageLevel". Defaults to `0`.
	* `debugLevel` - Sets the compiler option "debugLevel". Defaults to `1`.

	Documentation regarding what these values represent can be found [here](https://github.com/Roblox/luau/blob/bd229816c0a82a8590395416c81c333087f541fd/Compiler/include/luacode.h#L13-L39).
]=]
export type CompileOptions = {
	optimizationLevel: number?,
	coverageLevel: number?,
	debugLevel: number?,
}

--[=[
	@interface LoadOptions
	@within Luau

	The options passed while loading a luau chunk from an arbitrary string, or bytecode.

	This is a dictionary that may contain one or more of the following values:

	* `debugName` - The debug name of the closure. Defaults to `luau.load(...)`.
	* `environment` - A custom environment to load the chunk in. Setting a custom environment will deoptimize the chunk and forcefully disable codegen. Defaults to the global environment.
	* `injectGlobals` - Whether or not to inject globals in the custom environment. Has no effect if no custom environment is provided. Defaults to `true`.
	* `codegenEnabled` - Whether or not to enable codegen. Defaults to `false`.
]=]
export type LoadOptions = {
	debugName: string?,
	environment: { [string]: any }?,
	injectGlobals: boolean?,
	codegenEnabled: boolean?,
}

--[=[
	@interface FunctionCoverage
	@within Luau

	The coverage of one function inside a chunk, as returned by `luau.coverage`.

	This is a dictionary that contains the following values:

	* `name` - The name of the function. This is `nil` for the chunk itself and for anonymous functions.
	* `line` - The line the function is defined on.
	* `depth` - How deeply the function is nested. The chunk itself has a depth of `0`.
	* `hits` - A map from line number to the number of times that line has run. Lines that can not run are absent.
]=]
export type FunctionCoverage = {
	name: string?,
	line: number,
	depth: number,
	hits: { [number]: number },
}

--[=[
	@class Luau

	Built-in library for generating luau bytecode & functions.

	### Example usage

	```lua
	local luau = require("@lune/luau")

	local bytecode = luau.compile("print('Hello, World!')")
	local callableFn = luau.load(bytecode)

	-- Additionally, we can skip the bytecode generation and load a callable function directly from the code itself.
	-- local callableFn = luau.load("print('Hello, World!')")

	callableFn()
	```

	Since luau bytecode is highly compressible, it may also make sense to compress it using the `serde` library
	while transmitting large amounts of it.
]=]
local luau = {}

--[=[
	@within Luau

	Compiles sourcecode into Luau bytecode

	An error will be thrown if the sourcecode given isn't valid Luau code.

	### Example usage

	```lua
	local luau = require("@lune/luau")

	-- Compile the source to some highly optimized bytecode
	local bytecode = luau.compile("print('Hello, World!')", {
		optimizationLevel = 2,
		coverageLevel = 0,
		debugLevel = 1,
	})
	```

	@param source The string that will be compiled into bytecode
	@param compileOptions The options passed to the luau compiler that will output the bytecode

	@return luau bytecode
]=]
function luau.compile(source: string, compileOptions: CompileOptions?): string
	return nil :: any
end

--[=[
	@within Luau

	Generates a function from either bytecode or sourcecode

	An error will be thrown if the sourcecode given isn't valid luau code.

	### Example usage

	```lua
	local luau = require("@lune/luau")

	local bytecode = luau.compile("print('Hello, World!')")
	local callableFn = luau.load(bytecode, {
		debugName = "'Hello, World'"
	})

	callableFn()
	```

	@param source Either luau bytecode or string source code
	@param loadOptions The options passed to luau for loading the chunk

	@return luau chunk
]=]
function luau.load(source: string, loadOptions: LoadOptions?): (...any) -> ...any
	return nil :: any
end

--[=[
	@within Luau

	Reads the line coverage of a function and of every function defined inside it

	The function must come from bytecode that was compiled with a `coverageLevel` of `1` or `2`,
	otherwise no line will have any hits.

	An error will be thrown if the function given isn't a Luau function.

	### Example usage

	```lua
	local luau = require("@lune/luau")

	local bytecode = luau.compile(source, { coverageLevel = 1 })
	local chunk = luau.load(bytecode)

	chunk()

	for _, fn in luau.coverage(chunk) do
		for line, count in fn.hits do
			print(line, count)
		end
	end
	```

	@param fn The function to read the coverage of, most often a chunk returned by `luau.load`

	@return one entry per function, starting with the function given
]=]
function luau.coverage(fn: (...any) -> ...any): { FunctionCoverage }
	return nil :: any
end

return luau
