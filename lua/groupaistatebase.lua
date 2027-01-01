Hooks:PostHook(GroupAIStateBase, "sync_hostage_headcount", "sync_hostage_headcount_wfhud", function()
	managers.player:check_hostage_buffs()
end)

Hooks:PostHook(GroupAIStateBase, "set_unit_teamAI", "set_unit_teamAI_wfhud", function(self, unit)
	unit:character_damage():_set_hud_panel_hp()
end)


Hooks:PostHook(GroupAIStateBase, "on_enemy_registered", "on_enemy_registered_wfhud", function(self, unit)
	if not WFHud.settings.boss_bar then
		return
	end

	local tweak_table = unit:base()._tweak_table
	local is_boss = tweak_table:find("boss") and not tweak_table:find("stealth") and not tweak_table:find("no_armor")
	if not is_boss then
		return
	end

	if self:enemy_weapons_hot() then
		WFHud.boss_bar:set_unit(unit)
	else
		self:add_listener("wf_hud_boss", { "enemy_weapons_hot" }, function()
			if alive(unit) and not unit:character_damage()._dead then
				WFHud.boss_bar:set_unit(unit)
			end
		end)
	end
end)
