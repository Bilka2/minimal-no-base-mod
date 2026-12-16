-- This file contains all required items, including ones that are core prototypes.
--   Core prototypes are named prototypes that the game requires to always exist, for example a "copper-wire" item.

local properties = require("common-properties")

-- These functions are applied directly to the prototype table.
-- This allows to easily create many prototypes that inherit from the same base class/prototype, without copy pasting properties.
local function add_item_properties(prototype)
  prototype = properties.add_icon(prototype)
  prototype.stack_size = 1
  return prototype
end

local function add_selection_tool_properties(prototype)
  prototype = add_item_properties(prototype)
  prototype.select =
  {
    border_color = properties.color(),
    cursor_box_type = "entity",
    mode = "nothing"
  }
  prototype.alt_select =
  {
    border_color = properties.color(),
    cursor_box_type = "entity",
    mode = "nothing"
  }
  return prototype
end

-- Core item prototypes and some items required by other prototypes
data:extend({
  add_selection_tool_properties
  {
    type = "blueprint",
    name = "dummy-blueprint"
  },
  add_selection_tool_properties
  {
    type = "copy-paste-tool",
    name = "dummy-copy-paste-tool"
  },
  add_item_properties
  {
    type = "gun",
    name = "dummy-gun",
    attack_parameters = properties.attack_parameters()
  },
  add_item_properties
  {
    type = "item",
    name = "dummy-item"
  },
  add_selection_tool_properties
  {
    type = "upgrade-item",
    name = "dummy-upgrade-item"
  },
  add_item_properties
  {
    type = "item",
    name = "copper-wire"
  },
  add_item_properties
  {
    type = "item",
    name = "red-wire"
  },
  add_item_properties
  {
    type = "item",
    name = "green-wire"
  },
  add_item_properties
  {
    type = "item",
    name = "science"
  },
  add_item_properties
  {
    type = "item",
    name = "empty-module-slot"
  },
  add_item_properties
  {
    type = "item",
    name = "no-item"
  }
})
