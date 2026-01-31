SWEP.PrintName = "기본 권총"
SWEP.Author = "Custom"
SWEP.Purpose = "기본적인 권총입니다."
SWEP.Instructions = "좌클릭: 발사 | R: 재장전"

SWEP.Category = "기타"
SWEP.Slot = 1
SWEP.SlotPos = 1
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ViewModel = "models/weapons/v_pistol.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.ViewModelFOV = 62
SWEP.UseHands = true

SWEP.Primary.ClipSize = 18
SWEP.Primary.DefaultClip = 90  -- 탄창 18 + 예비탄 72 (스폰 시 지급)
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "Pistol"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = ""

SWEP.Weight = 5
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false

SWEP.DrawAmmo = true
SWEP.DrawCrosshair = true

-- 발사 설정
SWEP.Primary.Damage = 15
SWEP.Primary.NumShots = 1
SWEP.Primary.Spread = 0.02
SWEP.Primary.Recoil = 0.5
SWEP.Primary.Delay = 0.2
SWEP.Primary.Force = 1

SWEP.Primary.Sound = Sound("Weapon_Pistol.Single")

function SWEP:Initialize()
	self:SetHoldType("pistol")
end

function SWEP:PrimaryAttack()
	if not self:CanPrimaryAttack() then return end

	self:EmitSound(self.Primary.Sound)
	self:ShootBullet(self.Primary.Damage, self.Primary.NumShots, self.Primary.Spread)
	self:TakePrimaryAmmo(1)

	local owner = self:GetOwner()
	if IsValid(owner) and owner:IsPlayer() then
		owner:ViewPunch(Angle(-self.Primary.Recoil, 0, 0))
	end

	self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
end

function SWEP:SecondaryAttack()
	-- 보조 공격 없음 (조준 등으로 확장 가능)
end

function SWEP:Reload()
	if self:DefaultReload(ACT_VM_RELOAD) then
		-- 재장전 소리 등은 기본 동작에 포함됨
	end
end
