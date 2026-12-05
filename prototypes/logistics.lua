
---@diagnostic disable: need-check-nil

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

base_chest.icons = table.deepcopy(data.raw['proxy-container']['kashmiras-big-extender'].icons)

local base_item = table.deepcopy(data.raw.item['kashmiras-big-chest'])

base_item.icon = nil

local base_recipe = table.deepcopy(data.raw.recipe['kashmiras-big-chest'])

base_recipe.ingredients = {
    { type='item', name='kashmiras-big-extender', amount=1 },
    { type='item', name='advanced-circuit', amount=5 }
}

for i, settings in pairs{
    { 'storage', nil, 1, 'signal/singal_yellow.png', 'c' },
    { 'passive-provider', nil, nil, 'signal/singal_red.png', 'c' },
    { 'active-provider', nil, nil, 'signal/singal_purple.png', 'c' },
    { 'requester', 30, nil, 'signal/singal_yellow.png', 'e' },
    { 'buffer', 30, nil, 'signal/signal_green.png', 'd' },
} do
    local mode, trash, max_slots, icon, order = table.unpack(settings)

    local instance_chest = table.deepcopy(base_chest)
    
    instance_chest.name = 'kasmhiras-big-' .. mode .. '-chest'
    instance_chest.minable.results[1].name = instance_chest.name

    instance_chest.logistic_mode = mode
    instance_chest.max_logistic_slots = max_slots
    instance_chest.trash_inventory_size = trash

    instance_chest.robot_door.animation.layers[1].filename =
        '__kashmiras-big-beautiful-chests__/graphics/logistics/' .. mode .. '.png'

    instance_chest.icons[2].icon = '__base__/graphics/icons/' .. icon

    instance_chest.order = 'b[storage]-z[kash-bbc]-' .. order .. '[big-' .. mode .. '-chest]'

    local instance_item = table.deepcopy(base_item)

    instance_item.name = instance_chest.name
    instance_item.order = instance_chest.order
    instance_item.place_result = instance_chest.name
    instance_item.icons = instance_chest.icons

    local instance_recipe = table.deepcopy(base_recipe)

    instance_recipe.name = instance_chest.name
    instance_recipe.results[0].name = instance_chest.name

    data:extend{instance_chest, instance_item, instance_recipe}
end