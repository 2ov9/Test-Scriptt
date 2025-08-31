-- Define a table to represent the garden with fruits and their prices
local garden = {
    apple = 0.50,   -- Price per fruit in dollars
    banana = 0.30,
    cherry = 0.80,
    date = 0.60,
    elderberry = 1.20,
    fig = 0.70,
    grape = 0.40
}

-- Function to find the most expensive fruit
local function findMostExpensiveFruit(garden)
    local mostExpensiveFruit = nil
    local highestPrice = 0.0

    -- Iterate through the garden to find the most expensive fruit
    for fruit, price in pairs(garden) do
        if price > highestPrice then
            highestPrice = price
            mostExpensiveFruit = fruit
        end
    end

    return mostExpensiveFruit, highestPrice
end

-- Find and print the most expensive fruit
local mostExpensiveFruit, price = findMostExpensiveFruit(garden)
print("The most expensive fruit in the garden is " .. mostExpensiveFruit .. " at $" .. string.format("%.2f", price) .. " per fruit.")