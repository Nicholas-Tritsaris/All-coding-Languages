-- Hello World
print("Hello, World!")

-- Variables (global by default)
name = "Alice"
local age = 30  -- Local scope
local pi = 3.14159

-- Nil
local empty = nil

-- Tables (the only data structure)
local person = {
    name = "Alice",
    age = 30,
    city = "NYC"
}

-- Array-like table
local numbers = {10, 20, 30, 40, 50}
print(numbers[1])  -- 1-indexed!

-- Table operations
person.email = "alice@example.com"
person["phone"] = "555-0123"

-- Functions
function greet(name)
    return "Hello, " .. name .. "!"
end

-- Local function
local function add(a, b)
    return a + b
end

-- Anonymous functions
local multiply = function(a, b)
    return a * b
end

-- Multiple returns
function swap(a, b)
    return b, a
end

-- Variadic functions
function sum(...)
    local total = 0
    for _, v in ipairs({...}) do
        total = total + v
    end
    return total
end

-- Metatables
local t1 = {10, 20}
local t2 = {30, 40}

local mt = {
    __add = function(a, b)
        local result = {}
        for i = 1, #a do
            result[i] = a[i] + b[i]
        end
        return result
    end,
    
    __tostring = function(t)
        return "{" .. table.concat(t, ", ") .. "}"
    end
}

setmetatable(t1, mt)
setmetatable(t2, mt)

local t3 = t1 + t2

-- Object-oriented style
local Person = {}
Person.__index = Person

function Person.new(name, age)
    local self = setmetatable({}, Person)
    self.name = name
    self.age = age
    return self
end

function Person:greet()
    print("I'm " .. self.name)
end

-- Inheritance
local Student = setmetatable({}, Person)
Student.__index = Student

function Student.new(name, age, grade)
    local self = setmetatable(Person.new(name, age), Student)
    self.grade = grade
    return self
end

-- Iterators
function range(start, stop, step)
    step = step or 1
    return function()
        if start <= stop then
            local value = start
            start = start + step
            return value
        end
    end
end

for i in range(1, 10) do
    print(i)
end

-- Coroutines (lightweight threads)
local co = coroutine.create(function(a, b)
    print("Started", a)
    local c = coroutine.yield(a + b)
    print("Resumed with", c)
    return c * 2
end)

local ok, res = coroutine.resume(co, 10, 20)
print("Yielded:", res)
ok, res = coroutine.resume(co, 5)
print("Returned:", res)

-- Modules
-- mymodule.lua
local M = {}

function M.sayHello()
    print("Hello from module")
end

return M

-- main.lua
local mod = require("mymodule")
mod.sayHello()

-- String manipulation
local str = "Hello, World"
local upper = string.upper(str)
local sub = string.sub(str, 1, 5)
local found = string.find(str, "World")
local replaced = string.gsub(str, "World", "Lua")

-- Pattern matching
local date = "Today is 2024-01-15"
local year, month, day = string.match(date, "(%d+)-(%d+)-(%d+)")

-- File I/O
local file = io.open("data.txt", "r")
if file then
    local content = file:read("*all")
    file:close()
end

-- Error handling
local status, err = pcall(function()
    error("Something went wrong")
end)

if not status then
    print("Error:", err)
end

-- Environment
-- _G is the global table
-- setfenv/getfenv for environment manipulation (Lua 5.1)

-- Standard libraries
-- string, table, math, io, os, debug, coroutine, package