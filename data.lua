local properties = require("common-properties")
require("items")
require("entities")

-- Useful for filling out the default collision masks
local info = require("__core__/lualib/prototype-info")

-- The utility constants are defined in the core mod.
--   Removing this property means trigger-target-types "common" and "ground-unit" do not have to be created.
data.raw["utility-constants"]["default"].default_trigger_target_mask_by_type = nil
--   Clearing these properties means various default collision masks do not have to be created.
data.raw["utility-constants"]["default"].default_collision_masks = {}
for _,prototype_type in pairs(info["entity"].types) do
  data.raw["utility-constants"]["default"].default_collision_masks[prototype_type] = {layers = {ground_tile = true}}
end
for _,stock in pairs(info["rolling-stock"].types) do
  data.raw["utility-constants"]["default"].default_collision_masks[stock .. "/transition"] = {layers = {ground_tile = true}}
  data.raw["utility-constants"]["default"].default_collision_masks[stock .. "/elevated"] = {layers = {ground_tile = true}}
end
data.raw["utility-constants"]["default"].default_collision_masks["character/flying"] = {layers = {}}
data.raw["utility-constants"]["default"].default_collision_masks["gate/opened"] = {layers = {}}
data.raw["utility-constants"]["default"].default_collision_masks["projectile/hit"] = {layers = {}}
for _,signal in pairs(info["rail-signal-base"].types) do
  data.raw["utility-constants"]["default"].default_collision_masks[signal .. "/elevated"] = {layers = {ground_tile = true}}
end
data.raw["utility-constants"]["default"].default_collision_masks["rail-ramp/allow_on_deep_oil_ocean"] = {layers = {}}
data.raw["utility-constants"]["default"].default_collision_masks["rail-support/allow_on_deep_oil_ocean"] = {layers = {}}
data.raw["utility-constants"]["default"].building_collision_mask = {layers = {}}
data.raw["utility-constants"]["default"].show_chunk_components_collision_mask = {layers = {}}
data.raw["utility-constants"]["default"].water_collision_mask = {layers = {}}
data.raw["utility-constants"]["default"].ghost_layer = "ground_tile"
--   Set up the default processions to use the dummies
data.raw["utility-constants"]["default"].default_platform_procession_set =
{
  departure = {"dummy-departure-procession"},
  arrival = {"dummy-arrival-procession"}
}
data.raw["utility-constants"]["default"].default_planet_procession_set =
{
  departure = {"dummy-departure-procession"},
  arrival = {"dummy-arrival-procession"}
}
-- The "x-unknown" prototypes are defined in the core mod.
--   Setting the subgroup to an existing one means the default subgroup "fluid" does not have to be created.
data.raw["fluid"]["fluid-unknown"].subgroup = "other"
--   Setting the collision mask to something walkable means the game accepts this as the needed tile prototype.
data.raw["tile"]["tile-unknown"].collision_mask = {layers = {ground_tile = true}}

-- The god controller prototype is defined in the core mod.
--   Setting the crafting categories to an existing one means the recipe category "hand-crafting" does not have to be created.
data.raw["god-controller"]["default"].crafting_categories = {"crafting"}

-- Miscellaneous prototypes that are required by the required prototypes. Mostly categories.
data:extend({
  {
    type = "recipe-category",
    name = "crafting"
  },
  {
    type = "resource-category",
    name = "basic-solid"
  },
  {
    type = "fuel-category",
    name = "chemical"
  },
  {
    type = "ammo-category",
    name = "dummy-ammo-category"
  },
  {
    type = "equipment-category",
    name = "dummy-equipment-category"
  },
  {
    type = "optimized-particle",
    name = "dummy-optimized-particle",
    life_time = 2,
    pictures = properties.animation(),
    render_layer = properties.render_layer,
    render_layer_when_on_ground = properties.render_layer
  },
  properties.add_icon
  {
    type = "item-group",
    name = "intermediate-products"
  },
  {
    type = "collision-layer",
    name = "ground_tile"
  },
  {
    type = "procession",
    name = "dummy-arrival-procession",
    procession_style = 0,
    timeline = {duration = 1, layers = {{type = "pod-distance-traveled", frames = {{distance = 1, timestamp = 1}}}}},
    usage = "arrival"
  },
  {
    type = "procession",
    name = "dummy-departure-procession",
    procession_style = 0,
    timeline = {duration = 1, layers = {{type = "pod-distance-traveled", frames = {{distance = 1, timestamp = 1}}}}},
    usage = "departure"
  },
  {
    type = "procession",
    name = "dummy-intermezzo-procession",
    procession_style = 0,
    timeline = {duration = 1, layers = {{type = "pod-distance-traveled", frames = {{distance = 1, timestamp = 1}}}}},
    usage = "intermezzo"
  },
  {
    type = "impact-category",
    name = "default"
  }
})

-- The remaining core prototypes
--   Core prototypes are named prototypes that the game requires to always exist, for example a "signal-everything" virtual signal.
--   Core prototypes that are items or entities are included in items.lua and entities.lua respectively.
data:extend({
  {
    type = "airborne-pollutant",
    name = "pollution",
    affects_evolution = false,
    affects_water_tint = false,
    chart_color = properties.color(),
    icon = properties.sprite()
  },
  {
    type = "equipment-ghost",
    name = "dummy-equipment-ghost",
    sprite = properties.sprite(),
    take_result = "dummy-item"
  },
  {
    type = "item-subgroup",
    name = "other",
    group = "intermediate-products"
  },
  {
    type = "equipment-grid",
    name = "dummy-equipment-grid",
    equipment_categories = {"dummy-equipment-category"},
    height = 1,
    width = 1
  },
  properties.add_icon
  {
    type = "virtual-signal",
    name = "signal-everything",
    subgroup = "other"
  },
  properties.add_icon
  {
    type = "virtual-signal",
    name = "signal-anything",
    subgroup = "other"
  },
  properties.add_icon
  {
    type = "virtual-signal",
    name = "signal-each",
    subgroup = "other"
  },
  properties.add_icon
  {
    type = "virtual-signal",
    name = "signal-item-parameter",
    subgroup = "other"
  },
  properties.add_icon
  {
    type = "virtual-signal",
    name = "signal-fuel-parameter",
    subgroup = "other"
  },
  properties.add_icon
  {
    type = "virtual-signal",
    name = "signal-fluid-parameter",
    subgroup = "other"
  },
  properties.add_icon
  {
    type = "virtual-signal",
    name = "signal-signal-parameter",
    subgroup = "other"
  },
  {
    type = "damage-type",
    name = "physical"
  },
  {
    type = "damage-type",
    name = "impact"
  },
  {
    type = "damage-type",
    name = "electric"
  },
  properties.add_icon
  {
    type = "planet",
    name = "nauvis",
    distance = 1,
    orientation = 1
  },
  {
    type = "surface-property",
    name = "solar-power",
    default_value = 1
  },
  {
    type = "surface-property",
    name = "robot-energy-usage",
    default_value = 1
  },
  {
    type = "surface-property",
    name = "day-night-cycle",
    default_value = 1
  },
  properties.add_icon
  {
    type = "quality",
    name = "normal",
    color = properties.color(),
    level = 0
  },
  {
    type = "trivial-smoke",
    name = "smoke-building",
    animation = properties.animation(),
    duration = 1,
    cyclic = true
  }
})

-- The map settings are required, despite not being a core prototype. These map settings are simply a copy from the base mod.
data:extend({
  {
    type = "map-settings",
    name = "map-settings",

    asteroids =
    {
      spawning_rate = 1,
      max_ray_portals_expanded_per_tick = 100,
    },
    pollution=
    {
      enabled=true,
      diffusion_ratio=0.02,
      min_to_diffuse=15,
      ageing=1,
      expected_max_per_chunk=150,
      min_to_show_per_chunk=50,
      min_pollution_to_damage_trees = 60,
      pollution_with_max_forest_damage = 150,
      pollution_per_tree_damage = 50,
      pollution_restored_per_tree_damage = 10,
      enemy_attack_pollution_consumption_modifier = 1
    },

    enemy_evolution=
    {
      enabled=true,
      time_factor = 0.000004,
      destroy_factor = 0.002,
      pollution_factor = 0.0000009
    },

    enemy_expansion=
    {
      enabled = true,
      max_expansion_distance = 5,
      min_expansion_distance = 3,
      friendly_base_influence_radius = 6,
      enemy_building_influence_radius = 3,
      building_coefficient = 0.5,
      other_base_coefficient = 3.0,
      neighbouring_chunk_coefficient = 0.5,
      neighbouring_base_chunk_coefficient = 0.5,
      max_colliding_tiles_coefficient = 0.8,
      settler_group_min_size = 5,
      settler_group_max_size = 10,
      evolution_group_size_factor = 8.0,
      min_expansion_cooldown = 10 * 60 * 60,
      max_expansion_cooldown = 60 * 60 * 60,
      build_base_unit_dispatch_cooldown = 30 * 60
    },

    unit_group=
    {
      min_group_gathering_time = 3600,
      max_group_gathering_time = 10 * 3600,
      max_wait_time_for_late_members = 2 * 3600,
      max_group_radius = 30.0,
      min_group_radius = 5.0,
      max_member_speedup_when_behind = 1.4,
      max_member_slowdown_when_ahead = 0.6,
      max_group_slowdown_factor = 0.3,
      max_group_member_fallback_factor = 3,
      member_disown_distance = 10,
      tick_tolerance_when_member_arrives = 60,
      max_gathering_unit_groups = 30,
      max_unit_group_size = 200
    },

    path_finder=
    {
      fwd2bwd_ratio = 5,
      goal_pressure_ratio = 2,
      max_steps_worked_per_tick = 1000,
      max_work_done_per_tick = 8000,
      use_path_cache = true,
      short_cache_size = 5,
      long_cache_size = 25,
      short_cache_min_cacheable_distance = 10,
      short_cache_min_algo_steps_to_cache = 50,
      long_cache_min_cacheable_distance = 30,
      cache_max_connect_to_cache_steps_multiplier = 100,
      cache_accept_path_start_distance_ratio = 0.2,
      cache_accept_path_end_distance_ratio = 0.15,
      negative_cache_accept_path_start_distance_ratio = 0.3,
      negative_cache_accept_path_end_distance_ratio = 0.3,
      cache_path_start_distance_rating_multiplier = 10,
      cache_path_end_distance_rating_multiplier = 20,
      stale_enemy_with_same_destination_collision_penalty = 30,
      ignore_moving_enemy_collision_distance = 5,
      enemy_with_different_destination_collision_penalty = 30,
      general_entity_collision_penalty = 10,
      general_entity_subsequent_collision_penalty = 3,
      extended_collision_penalty = 3,
      max_clients_to_accept_any_new_request = 10,
      max_clients_to_accept_short_new_request = 100,
      direct_distance_to_consider_short_request = 100,
      short_request_max_steps = 1000,
      short_request_ratio = 0.5,
      min_steps_to_check_path_find_termination = 2000,
      start_to_goal_cost_multiplier_to_terminate_path_find = 2000.0,
      overload_levels = {0, 100, 500},
      overload_multipliers = {2, 3, 4},
      negative_path_cache_delay_interval = 20,
    },
    max_failed_behavior_count = 3,

    difficulty_settings = {}
  }
})
