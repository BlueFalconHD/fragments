-- Route class
-- Represents a page route in the application
-- Array of path elements

Route = {}

-- Constructor
function Route:new(path)
    local o = {}
    setmetatable(o, self)
    self.__index = self
    o.path = path or {}
    return o
end

-- Get the full path as a string
function Route:getPath()
    return table.concat(self.path, "/")
end

-- Get the path elements as an array
function Route:getPathElements()
    return self.path
end

-- Add a path element
function Route:addPathElement(element)
    table.insert(self.path, element)
end

-- Remove the last path element
function Route:removeLastPathElement()
    table.remove(self.path)
end

-- Clear all path elements
function Route:clearPath()
    self.path = {}
end

-- Print the route for debugging
function Route:printRoute()
    print("Route: " .. self:getPath())
end
