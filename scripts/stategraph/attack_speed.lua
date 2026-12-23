local function AttackSpeedStategraphPostInit(sg)


    for _, statename in ipairs(TUNING.WIRRA_STATEGRAPH_ATTACKS_WHITELIST) do
        local state = sg.states[statename]

        if state ~= nil and state.onenter ~= nil then
            local _onenter = state.onenter

            state.onenter = function(inst, ...)
                local item

                if inst._wildchild_attack_speed then

				else
                    return _onenter(inst, ...)
                end
				local mult = 1
				if inst._wildchild_attack_speed then
					mult = inst._wildchild_attack_speed
				end


                local _SetTimeout = inst.sg.SetTimeout

                inst.sg.SetTimeout = function(sgself, timeout)
                    _SetTimeout(sgself, timeout * mult)
                end

                _onenter(inst, ...)

                inst.sg.SetTimeout = _SetTimeout
            end
        end
    end
end

AddStategraphPostInit("wilson", AttackSpeedStategraphPostInit)