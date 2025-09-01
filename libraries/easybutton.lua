local EasyButton = {}

function EasyButton:new(x, y, w, h, text, onClick)
    local btn = {}
    setmetatable(btn, self)
    self.__index = self

    btn.x = x
    btn.y = y
    btn.w = w
    btn.h = h
    btn.text = text or ""
    btn.onClick = onClick or function() end
    btn.isHovered = false
    btn.isPressed = false

    return btn
end

function EasyButton:update()
    local mx, my = love.mouse.getPosition()
    self.isHovered = mx > self.x and mx < self.x + self.w and my > self.y and my < self.y + self.h

    if self.isHovered and love.mouse.isDown(1) then
        self.isPressed = true
    elseif self.isPressed then
        self.isPressed = false
        if self.isHovered then
            self.onClick()
        end
    end
end

function EasyButton:draw()
    if self.isHovered then
        love.graphics.setColor(0.7, 0.7, 0.7)
    else
        love.graphics.setColor(1, 1, 1)
    end
    love.graphics.rectangle("fill", self.x, self.y, self.w, self.h)
    love.graphics.setColor(0, 0, 0)
    love.graphics.printf(self.text, self.x, self.y + self.h / 2 - 6, self.w, "center")
end

return EasyButton
