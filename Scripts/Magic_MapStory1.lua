--大衍神算
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("Magic_MapStory");

local SECRET = {53,76}


function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)	
	return true;
end

function tbMagic:MagicEnter(IDs, IsThing)
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束		
	self:SetProgress(duration/self.magic.Param1);
	if duration >= self.magic.Param1 then	
		return 1;	
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	local MsgShowMgr = CS.XiaWorld.MsgShowMgr.Instance
	if success == true then
		local LuaHelper = self.bind.LuaHelper;
		local daohang = LuaHelper:GetDaoHang();
		local rate = daohang / 4000 * (LuaHelper:GetIntelligence() + LuaHelper:GetLuck());
		if world:CheckRate(rate) then
			if MsgShowMgr:CheckEventHide("dayanshensuan") == false then
				world:ShowStoryBox(XT("大衍神算施展成功，获得一条秘闻。"), XT("大衍神算"));
            end
			local eventID = world:RandomInt(SECRET[1],SECRET[2])
			if eventID == 60 then
				eventID = 59;
			end
			GameEventMgr:TriggerEvent(eventID)
		else
			if MsgShowMgr:CheckEventHide("dayanshensuan") == false then
				world:ShowStoryBox(XT("大衍神算施展失败。"), XT("大衍神算"));
            end
		end
	end
end

function tbMagic:OnGetSaveData()
	return nil;	
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	

end
