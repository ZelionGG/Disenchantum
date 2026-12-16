local AddonName, Engine = ...;

local LibStub = LibStub;
local AceLocale = LibStub:GetLibrary("AceLocale-3.0");
local L = AceLocale:NewLocale(AddonName, "koKR", false, false);
if not L then return end

-- Reference:
-- Some strings below are sourced from BlizzardInterfaceResources.
-- Source: https://github.com/Ketho/BlizzardInterfaceResources/blob/live/Resources/GlobalStrings/koKR.lua
-- @Translation Team: If you find a false positive (a string that should stay identical),
-- add `-- @no-translate` at the end of the line so the locale sync script ignores untranslated detection and stale marking when enUS changes.

-- TODO: L["ADDON_NAME"] = "Disenchantum"
-- TODO: L["WINDOW_SUBTITLE"] = "Queue items from your bags, then click Disenchant"
-- TODO: L["SIDEBAR_BAGS_DESC"] = "Disenchantable items matching your filters. Right-click to blacklist"
-- TODO: L["WORKSPACE_QUEUE_TITLE"] = "Queue"
-- TODO: L["WORKSPACE_QUEUE_DESC"] = "Double-click an item to add it. Drag queued rows to reorder"
-- TODO: L["BUTTON_ADD_ALL"] = "Add all"
-- TODO: L["BUTTON_BLACKLIST"] = "Blacklist"
-- TODO: L["BUTTON_CLEAR_QUEUE"] = "Clear"
-- TODO: L["BUTTON_OPEN_DISENCHANTER"] = "Open Disenchantum"
-- TODO: L["BUTTON_ORDER_BY"] = "Order by"
-- TODO: L["BUTTON_GROUP_BY"] = "Group by"
-- TODO: L["BUTTON_CHANGELOG"] = "Changelog"
-- TODO: L["CHANGELOG_TITLE"] = "Changelog"
-- TODO: L["CHANGELOG_IMPORTANT"] = "Important"
-- TODO: L["CHANGELOG_NEW"] = "New"
-- TODO: L["CHANGELOG_BUGFIXES"] = "Bugfixes"
-- TODO: L["CHANGELOG_IMPROVEMENT"] = "Improvement"
-- TODO: L["EMPTY_CHANGELOG"] = "No changelog entries"
-- TODO: L["BIND_BOE"] = "BoE"
-- TODO: L["BIND_BOP"] = "BoP"
-- TODO: L["BIND_BOU"] = "BoU"
-- TODO: L["BIND_ACCOUNT"] = "Account"
-- TODO: L["SORT_NAME"] = "Alphabetical"
-- TODO: L["SORT_SLOT"] = "Armor type"
-- TODO: L["FILTER_CURRENT_EXPANSION"] = "Current expansion items"
-- TODO: L["FILTER_CRAFTED"] = "Crafted"
-- TODO: L["FILTER_EXCLUDE_CRAFTED"] = "Exclude crafted items"
-- TODO: L["LABEL_COMPARTMENT"] = "Compartment icon"
-- TODO: L["LABEL_AUTO_LOOT_REAGENTS"] = "Auto loot reagents"
-- TODO: L["FMT_QUEUE_COUNT"] = "%d / %d"
-- TODO: L["FMT_SESSION_ITEMS"] = "%d disenchanted"
-- TODO: L["FMT_SESSION_CHIP_COUNT"] = "x%d"
-- TODO: L["FMT_SESSION_MORE"] = "+%d"
-- TODO: L["TOOLTIP_CLICK_TO_USE"] = "Click to use"
-- TODO: L["EMPTY_SESSION"] = "No disenchants this session"
-- TODO: L["FMT_CAST_REMAINING"] = "%.1fs"
-- TODO: L["EMPTY_BAGS"] = "No disenchantable items in bags"
-- TODO: L["EMPTY_SEARCH"] = "No items match your search"
-- TODO: L["SEARCH_PLACEHOLDER"] = "Search bags"
-- TODO: L["SEARCH_CRITERIA"] = "name, ilvl, slot, bind, expansion"
-- TODO: L["FMT_BAGS_HIDDEN_BY_FILTERS"] = "%d disenchantable items hidden by filters. Open Filters to show them"
-- TODO: L["EMPTY_BLACKLIST"] = "No ignored items"
-- TODO: L["EMPTY_QUEUE"] = "Queue is empty. Add items from your bags"
-- TODO: L["CONFIRM_BLACKLIST"] = "Ignore this item? It will be hidden from Bags and Add all."
-- TODO: L["CONFIRM_QUEUE_CRAFTED"] = "Queue this crafted item?"
-- TODO: L["CONFIRM_QUEUE_CRAFTED_N"] = "Queue %d crafted items?"
-- TODO: L["MINIMAP_TOOLTIP"] = "Open Disenchantum"
-- TODO: L["WARN_NOT_ENCHANTER_TITLE"] = "This character does not have the Enchanting profession"
-- TODO: L["WARN_NOT_ENCHANTER_BODY"] = "Enchanting profession is required to disenchant items. The Disenchant button will stay disabled until Enchanting is learned."
-- TODO: L["BINDING_HEADER"] = "Disenchantum"
-- TODO: L["BINDING_CAST"] = "Disenchant next queued item"
