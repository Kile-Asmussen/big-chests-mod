
---@diagnostic disable: need-check-nil

local lib = require 'scripts.lib'

local base_chest = table.deepcopy(data.raw.container['kashmiras-big-chest']) --[[@as data.LogisticContainerPrototype]]

base_chest.type = 'logistic-container'
base_chest.subgroup = 'logistic-network'

---@type data.RobotDoorSpecification
local door = { 
    animation_sound = table.deepcopy(data.raw['logistic-container']['storage-chest'].robot_door.animation_sound),
    animation = base_chest.picture --[[@as data.Animation]],
    opened_duration = 9,
    location_offset = {0, -1},
}

base_chest.robot_door = door

for i = 1, 5 do
    base_chest.robot_door.animation_sound.variations[i].volume = 0.4
end

base_chest.robot_door.animation.layers[1].frame_count = 5
base_chest.robot_door.animation.layers[1].animation_speed = 0.5

base_chest.robot_door.animation.layers[2].repeat_count = 5

base_chest.icon = nil
base_chest.icons = {
    { icon = '__kashmiras-big-beautiful-chests__/graphics/icons/big-chest.png', icon_size = 64, scale = 0.5 },
}

local base_item = table.deepcopy(data.raw.item['kashmiras-big-chest'])

base_item.icon = nil
base_item.subgroup = 'logistic-network'

local base_recipe = table.deepcopy(data.raw.recipe['kashmiras-big-chest'])

base_recipe.subgroup = 'logistic-network'
base_recipe.ingredients = {
    { type='item', name='kashmiras-big-chest', amount=1 },
    { type='item', name='advanced-circuit', amount=5 },
    { type='item', name='electronic-circuit', amount=10 }
}

for i, settings in pairs{
    { 'active-provider', nil, nil, { 0.9, 0.6, 0.9 }, 'a', { 'logistic-system' } },
    { 'passive-provider', nil, nil, { 1, 0.6, 0.6 }, 'b', { 'construction-robotics', 'logistic-robotics' } },
    { 'storage', nil, 1, { 0.9, 0.9, 0.5 }, 'c', { 'construction-robotics', 'logistic-robotics' } },
    { 'requester', 30, nil, { 0.7, 0.7, 1 }, 'e', { 'logistic-system' } },
    { 'buffer', 30, nil, { 0.6, 1, 0.6 }, 'd', { 'logistic-system' } },
} do
    local mode, trash, max_slots, tint, order, techs = table.unpack(settings)

    local instance_chest = table.deepcopy(base_chest)
    
    instance_chest.name = 'kashmiras-big-' .. mode .. '-chest'
    instance_chest.minable.results[1].name = instance_chest.name

    instance_chest.logistic_mode = mode
    instance_chest.max_logistic_slots = max_slots
    instance_chest.trash_inventory_size = trash

    instance_chest.robot_door.animation.layers[1].filename =
        '__kashmiras-big-beautiful-chests__/graphics/logistics/' .. mode .. '.png'

    instance_chest.icons[1].tint = tint

    instance_chest.order = 'b[storage]-z[kash-bbc]-' .. order

    local instance_item = table.deepcopy(base_item)

    instance_item.name = instance_chest.name
    instance_item.order = instance_chest.order
    instance_item.place_result = instance_chest.name
    instance_item.icons = instance_chest.icons

    local instance_recipe = table.deepcopy(base_recipe)

    instance_recipe.name = instance_chest.name
    instance_recipe.order = instance_chest.order
    instance_recipe.results[1].name = instance_chest.name

    for _, tech in pairs(techs) do
        lib.insert(
            data.raw.technology[tech].effects,
            { type='unlock-recipe', recipe=instance_chest.name }
        )
    end

    data:extend{instance_chest, instance_item, instance_recipe}
end