---@diagnostic disable: need-check-nil

local lib = require 'scripts.lib'

---@type data.ProxyContainerPrototype
local big_extender = table.deepcopy(data.raw.container['kashmiras-big-chest']) --[[@as data.ProxyContainerPrototype]]

big_extender.type = 'proxy-container'
big_extender.name = 'kashmiras-big-extender'
big_extender.minable.results = {{type='item', name='kashmiras-big-extender', amount=1}}
big_extender.order = 'z[kash-bbc]-b[big-extender]'
big_extender.picture.layers[1].filename = '__kashmiras-big-beautiful-chests__/graphics/big-extender-2.png'
big_extender.icon = '__kashmiras-big-beautiful-chests__/graphics/icons/big-extender.png'

if mods['base'] < '2.1.21' then
    big_extender.circuit_connector = big_extender.circuit_connector[1]
end

big_extender.draw_inventory_content = false

local extender_item = table.deepcopy(data.raw.item['kashmiras-big-chest'])
extender_item.name=big_extender.name
extender_item.place_result = big_extender.name
extender_item.order = big_extender.order
extender_item.icon = big_extender.icon 


---@type data.RecipePrototype
local extender_recipe = table.deepcopy(data.raw.recipe['kashmiras-big-chest'])

extender_recipe.name = big_extender.name
extender_recipe.order = big_extender.order
extender_recipe.icon = big_extender.icon 
extender_recipe.ingredients = {
        { type='item', name='kashmiras-big-chest', amount=1 },
        { type='item', name='electronic-circuit', amount=10 },
    }
extender_recipe.results = {{type='item', name='kashmiras-big-extender', amount=1}}

lib.insert(data.raw.technology['automation-2'].effects, {type='unlock-recipe', recipe='kashmiras-big-extender'})

data:extend{
    big_extender,
    extender_item,
    extender_recipe
}
