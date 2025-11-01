DeriveGamemode("sandbox")

GM.Name 	= "Flood 2.2"
GM.Author 	= "2.0 by Mythikos & Freezebug,2.2 by [TW]Rain_bob"
GM.Version  = "2.2.0"
GM.Email 	= "n/a"
GM.Website 	= "n/a"

-- Include Shared files
for _, file in pairs (file.Find("flood/gamemode/shared/*.lua", "LUA")) do
   include("flood/gamemode/shared/"..file); 
end

TEAM_PLAYER = 2

team.SetUp(TEAM_PLAYER, "Boaters", Color(16, 153, 156))

-- Format coloring because garry likes vectors for playermodels
function GM:FormatColor(col)
	col = Color(col.r * 255, col.g * 255, col.b * 255)
	return col
end

-- Actual bunnyhop movement
function GM:StartCommand(ply, cmd)
	if bit.band(cmd:GetButtons(), IN_JUMP) ~= 0 then 
		if not ply:IsOnGround() 
			and ply:GetMoveType() ~= MOVETYPE_LADDER 
			and ply:GetMoveType() ~= MOVETYPE_NOCLIP
			and ply:WaterLevel() < 2 then
			
			cmd:SetButtons(bit.band(cmd:GetButtons(), bit.bnot(IN_JUMP)))
		end
	end
end