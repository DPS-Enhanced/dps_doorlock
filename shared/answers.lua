-- DPS: this resource is called dps_doorlock, and every other resource calls it by the name
-- ox_doorlock, as exports.ox_doorlock:getDoor(...). One resource calls another's function
-- through an event named for the resource and the function, and the manifest's
-- `provide 'ox_doorlock'` does not cover those. So each function is offered under both names.
local ANSWERS_TO <const> = 'ox_doorlock'
local answersToOwnName <const> = GetCurrentResourceName() == ANSWERS_TO

---Offers a function to other resources, under this resource's name and under ox_doorlock.
---@param name string
---@param fn function
function Offer(name, fn)
    exports(name, fn)

    if answersToOwnName then return end

    AddEventHandler(('__cfx_export_%s_%s'):format(ANSWERS_TO, name), function(setCallback)
        setCallback(fn)
    end)
end
