--
-- DESCRIPTION
--
-- @COMPANY **
-- @AUTHOR **
-- @DATE ${date} ${time}
--

---@type BP_ThirdPersonCharacter_C
local M = UnLua.Class()

-- function M:Initialize(Initializer)
-- end

-- function M:UserConstructionScript()
-- end

-- function M:ReceiveBeginPlay()
-- end

-- function M:ReceiveEndPlay()
-- end

function M:ReceiveTick(DeltaSeconds)
    local AnimInstance = self.Mesh:GetAnimInstance()
    if not AnimInstance then
        return
    end

    AnimInstance.Speed = self:GetVelocity():Size2D()

    local CharacterMovement = self.CharacterMovement
    AnimInstance.IsFalling = CharacterMovement and CharacterMovement:IsFalling() or false

    print(string.format("ABP_Dania Speed: %.2f, IsFalling: %s", AnimInstance.Speed, tostring(AnimInstance.IsFalling)))
end

-- function M:ReceiveAnyDamage(Damage, DamageType, InstigatedBy, DamageCauser)
-- end

-- function M:ReceiveActorBeginOverlap(OtherActor)
-- end

-- function M:ReceiveActorEndOverlap(OtherActor)
-- end

return M
