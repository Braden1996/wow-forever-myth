--!strict
local Task = require("@truemyth/Task")

local Listener = require("./Listener")

type Task<T, E> = Task.Task<T, E>

type function readerOf(handler: type, result: type): type
	if not handler:is("function") then
		error("expected an event of EventPayloads, got " .. tostring(handler), 0)
	end
	return types.newfunction(handler:parameters(), { head = { result } })
end

export type Reader<E, T> = readerOf<EventHandler<E>, T>

local Events = {}

local function uncheckedRead(read: unknown): (...unknown) -> unknown
	return read :: (...unknown) -> unknown
end

local function uncheckedDeferred(deferred: unknown): Task.Deferred<unknown, never>
	return deferred :: Task.Deferred<unknown, never>
end

local function uncheckedBurstDeferred(deferred: unknown): Task.Deferred<{ unknown }, never>
	return deferred :: Task.Deferred<{ unknown }, never>
end

local function uncheckedBurstTask<T>(task: Task<{ unknown }, never>): Task<{ T }, never>
	return task :: Task<{ T }, never>
end

local function uncheckedTask<T>(task: Task<unknown, never>): Task<T, never>
	return task :: Task<T, never>
end

local function nextAny(event: FrameEvent, read: (...unknown) -> unknown): Task<unknown, never>
	local deferred = uncheckedDeferred(Task.withResolvers())
	local unsubscribe: Listener.Unsubscribe
	unsubscribe = Listener.subscribe(event, function(...: unknown)
		unsubscribe()
		deferred.resolve(read(...))
	end)
	return deferred.task
end

local function nextBurstAny(event: FrameEvent, seconds: number, read: (...unknown) -> unknown): Task<{ unknown }, never>
	local deferred = uncheckedBurstDeferred(Task.withResolvers())
	local burst: { unknown } = {}
	local count = 0
	local unsubscribe: Listener.Unsubscribe
	unsubscribe = Listener.subscribe(event, function(...: unknown)
		if count == 0 then
			C_Timer.After(seconds, function()
				unsubscribe()
				deferred.resolve(burst)
			end)
		end
		count += 1
		burst[count] = read(...)
	end)
	return deferred.task
end

function Events.next<T, A...>(event: FrameEvent, read: (A...) -> T): Task<T, never>
	return uncheckedTask(nextAny(event, uncheckedRead(read)))
end

function Events.nextBurst<T, A...>(event: FrameEvent, seconds: number, read: (A...) -> T): Task<{ T }, never>
	return uncheckedBurstTask(nextBurstAny(event, seconds, uncheckedRead(read)))
end

return Events
