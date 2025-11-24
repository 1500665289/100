-- 加速版迷雾全开
local Hui = GameMain:NewMod("加速版迷雾全开")

-- 进入游戏后
function Hui:OnEnter()
    -- 延迟执行，确保游戏完全加载
    GameMain:GetMod("VSLua"):DelayCall(0.5, function()
        -- 安全地开启迷雾驱散
        if CS and CS.XiaWorld and CS.XiaWorld.World and CS.XiaWorld.World.Instance then
            local world = CS.XiaWorld.World.Instance
            if world and world.map then
                world.map:SetNoFog()
                print("迷雾已驱散！")
            else
                print("错误：无法获取地图实例")
            end
        else
            print("错误：游戏世界未就绪")
        end
    end)
end

-- 可选：添加重新加载迷雾的功能（用于调试）
function Hui:ReloadFog()
    if CS and CS.XiaWorld and CS.XiaWorld.World and CS.XiaWorld.World.Instance then
        local world = CS.XiaWorld.World.Instance
        if world and world.map then
            world.map:SetFog()
            print("迷雾已重新加载")
        end
    end
end
