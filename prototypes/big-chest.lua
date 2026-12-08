---@diagnostic disable: need-check-nil

local lib = require 'scripts.lib'

local big_chest = table.deepcopy(data.raw.container['steel-chest'])

big_chest.name = 'kashmiras-big-chest'
big_chest.corpse = 'medium-small-remnants'
big_chest.dying_explosion = data.raw["storage-tank"]["storage-tank"].dying_explosion
big_chest.minable.results = {{type='item', name='kashmiras-big-chest', amount=1}}

big_chest.collision_box = {{-0.85,-0.85}, {0.85,0.85}}
big_chest.selection_box = {{-1,-1}, {1,1}}

big_chest.localised_name = nil

big_chest.icon = '__kashmiras-big-beautiful-chests__/graphics/icons/big-chest.png'
big_chest.icon_size = 64

big_chest.subgroup = 'storage'
big_chest.order = 'z[kash-bbc]-a[big-chest]'

big_chest.inventory_size = 96
big_chest.inventory_type = 'with_filters_and_bar'


---@type integer
local max_link_distance = settings.startup['kashmiras-big-extender-distance'].value --[[@as integer]]

local quality_boost = 0

if settings.startup['kashmiras-big-extender-quality-boost'] then
    quality_boost = settings.startup['kashmiras-big-extender-quality-boost'].value --[[@as integer]]
end

---@type table<data.QualityID, data.LocalisedString>?
local quality_values = nil

if feature_flags.quality then

    quality_values = {}
    for _, quality in pairs(data.raw.quality) do
        quality_values[quality.name] = tostring(max_link_distance + quality_boost * quality.level)
    end

end

---@type data.CustomTooltipField
local connection_distance_tooltip = {
    name = {'tooltip.kashmiras-big-extender-range'},
    value = tostring(max_link_distance),
    order = 255,
    quality_header = 'quality-tooltip.increases',
    quality_values = quality_values,
}

big_chest.custom_tooltip_fields = {connection_distance_tooltip}

lib.map_shifts(big_chest.circuit_connector, function(c) return {c[1] + 0.5, c[2] + 0.5} end)
lib.set_scale(big_chest.picture, 2)
lib.set_scale(big_chest.water_reflection, 2)

big_chest.picture.layers[1].scale = 0.5
big_chest.picture.layers[1].width = 136
big_chest.picture.layers[1].height = 168
big_chest.picture.layers[1].filename = '__kashmiras-big-beautiful-chests__/graphics/big-chest-3.png'

local big_chest_item = table.deepcopy(data.raw.item['steel-chest'])
big_chest_item.name='kashmiras-big-chest'
big_chest_item.localised_name = nil
big_chest_item.stack_size = 20
big_chest_item.place_result = 'kashmiras-big-chest'
big_chest_item.weight = 1000000 / 10
big_chest_item.order = big_chest.order
big_chest_item.subgroup = big_chest.subgroup
big_chest_item.icon = '__kashmiras-big-beautiful-chests__/graphics/icons/big-chest.png'

---@type data.RecipePrototype
local big_chest_recipe = {
    type = 'recipe',
    name = 'kashmiras-big-chest',
    energy_required = 1,
    order = big_chest.order,
    enabled = false,
    subgroup = big_chest.subgroup,
    ingredients = {
        { type='item', name='steel-plate', amount=16 },
        { type='item', name='iron-gear-wheel', amount=4 },
        { type='item', name='copper-plate', amount=2 },
    },
    results = {{type='item', name='kashmiras-big-chest', amount=1}}
}

lib.insert(data.raw.technology['automation-2'].effects, {type='unlock-recipe', recipe='kashmiras-big-chest'})

data:extend{
    big_chest,
    big_chest_item,
    big_chest_recipe
}
