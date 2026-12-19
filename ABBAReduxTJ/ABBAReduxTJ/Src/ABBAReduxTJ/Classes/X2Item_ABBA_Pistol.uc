class X2Item_ABBA_Pistol extends X2Item_DefaultWeapons config(ABBA_Pistol_Options);

// Variables from config - GameData_WeaponData.ini
// ***** Damage arrays for attack actions  *****

var config WeaponDamageValue ABBA_PISTOL_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_PISTOL_LASER_BASEDAMAGE;
var config WeaponDamageValue ABBA_PISTOL_PLASMA_BASEDAMAGE;
var config WeaponDamageValue ABBA_PISTOL_LASERM2_BASEDAMAGE;
var config WeaponDamageValue ABBA_PISTOL_PLASMAM2_BASEDAMAGE;

var config array<int> ABBA_PISTOL_RANGE;

// ***** Core properties and variables for weapons *****
var config int ABBA_PISTOL_CONVENTIONAL_AIM;
var config int ABBA_PISTOL_CONVENTIONAL_CRITCHANCE;
var config int ABBA_PISTOL_CONVENTIONAL_ISOUNDRANGE;
var config int ABBA_PISTOL_CONVENTIONAL_IENVIRONMENTDAMAGE;

var config int ABBA_PISTOL_LASER_AIM;
var config int ABBA_PISTOL_LASER_CRITCHANCE;
var config int ABBA_PISTOL_LASER_ISOUNDRANGE;
var config int ABBA_PISTOL_LASER_IENVIRONMENTDAMAGE;

var config int ABBA_PISTOL_LASER_BLACKMARKET_VALUE;
var config array<name> ABBA_PISTOL_LASER_REQUIRED_TECHS;
var config array<name> ABBA_PISTOL_LASER_BUILD_COST_TYPE;
var config array<int> ABBA_PISTOL_LASER_BUILD_COST_QUANTITY;

var config int ABBA_PISTOL_PLASMA_AIM;
var config int ABBA_PISTOL_PLASMA_CRITCHANCE;
var config int ABBA_PISTOL_PLASMA_ISOUNDRANGE;
var config int ABBA_PISTOL_PLASMA_IENVIRONMENTDAMAGE;

var config int ABBA_PISTOL_PLASMA_BLACKMARKET_VALUE;
var config array<name> ABBA_PISTOL_PLASMA_REQUIRED_TECHS;
var config array<name> ABBA_PISTOL_PLASMA_BUILD_COST_TYPE;
var config array<int> ABBA_PISTOL_PLASMA_BUILD_COST_QUANTITY;

var config int ABBA_PISTOL_LASERM2_AIM;
var config int ABBA_PISTOL_LASERM2_CRITCHANCE;
var config int ABBA_PISTOL_LASERM2_ISOUNDRANGE;
var config int ABBA_PISTOL_LASERM2_IENVIRONMENTDAMAGE;

var config int ABBA_PISTOL_LASERM2_BLACKMARKET_VALUE;
var config array<name> ABBA_PISTOL_LASERM2_REQUIRED_TECHS;
var config array<name> ABBA_PISTOL_LASERM2_BUILD_COST_TYPE;
var config array<int> ABBA_PISTOL_LASERM2_BUILD_COST_QUANTITY;

var config int ABBA_PISTOL_PLASMAM2_AIM;
var config int ABBA_PISTOL_PLASMAM2_CRITCHANCE;
var config int ABBA_PISTOL_PLASMAM2_ISOUNDRANGE;
var config int ABBA_PISTOL_PLASMAM2_IENVIRONMENTDAMAGE;

var config int ABBA_PISTOL_PLASMAM2_BLACKMARKET_VALUE;
var config array<name> ABBA_PISTOL_PLASMAM2_REQUIRED_TECHS;
var config array<name> ABBA_PISTOL_PLASMAM2_BUILD_COST_TYPE;
var config array<int> ABBA_PISTOL_PLASMAM2_BUILD_COST_QUANTITY;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_PISTOL_Conventional());
	Weapons.AddItem(CreateTemplate_ABBA_PISTOL_LASER());
	Weapons.AddItem(CreateTemplate_ABBA_PISTOL_PLASMA());
	Weapons.AddItem(CreateTemplate_ABBA_PISTOL_LASERM2());
	Weapons.AddItem(CreateTemplate_ABBA_PISTOL_PLASMAM2());

	return Weapons;
}

static function X2DataTemplate CreateTemplate_ABBA_PISTOL_Conventional()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_PISTOL_CV');
	Template.EquipSound = "Secondary_Weapon_Equip_Conventional";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'pistol';
	Template.WeaponTech = 'conventional';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Pistol";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 1;
	Template.RangeAccuracy = default.ABBA_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_PISTOL_CONVENTIONAL_BASEDAMAGE;
	Template.Aim = default.ABBA_PISTOL_CONVENTIONAL_AIM;
	Template.CritChance = default.ABBA_PISTOL_CONVENTIONAL_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_PISTOL_CONVENTIONAL_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_PISTOL_CONVENTIONAL_IENVIRONMENTDAMAGE;
	Template.bCanBeDodged = false;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 
	
	Template.InfiniteAmmo = true;

	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	//Template.Abilities.AddItem('PistolStandardShot');
	//Template.Abilities.AddItem('ABBDuplexFire');
	Template.Abilities.AddItem('ABBPistolCloseCombatSpecialist');
	Template.Abilities.AddItem('EasyHandling');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_PISTOL_CONVENTIONAL_CRITCHANCE);
	Template.SetUIStatMarkup(class'XLocalizedData'.default.PierceLabel, eStat_ArmorPiercing, default.ABBA_PISTOL_CONVENTIONAL_BASEDAMAGE.Pierce);

	Template.SetAnimationNameForAbility('ABBDuplexFire', 'FF_FireMultiShotConvA');
	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotConvA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE1Pistol.WP_TLE1Pistol";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "LWSMG_CV.Meshes.SK_LWConvSMG_MagA", , "img:///UILibrary_SMG.conventional.LWConvSMG_MagA");
	//Template.AddDefaultAttachment('Optic', "LWSMG_CV.Meshes.SK_LWConvSMG_OpticA", , "img:///UILibrary_SMG.conventional.LWConvSMG_OpticA");
	//Template.AddDefaultAttachment('Stock', "LWSMG_CV.Meshes.SK_LWConvSMG_Stock");  // renamed to just 'Stock' when fixing seaming issues for TTP 52
	//Template.AddDefaultAttachment('StockB', "", , "img:///UILibrary_SMG.conventional.LWConvSMG_StockA");  // attach image to StockB so it gets replaced with ugprade
	//Template.AddDefaultAttachment('Trigger', "ConvAssaultRifle.Meshes.SM_ConvAssaultRifle_TriggerA", , "img:///UILibrary_SMG.conventional.LWConvSMG_TriggerA"); // re-use Assault Rifle trigger
	//Template.AddDefaultAttachment('Light', "ConvAttachments.Meshes.SM_ConvFlashLight"); //, , "img:///UILibrary_Common.ConvAssaultRifle.ConvAssault_LightA");  // re-use common conventional flashlight
//
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = true;
	Template.bInfiniteItem = true; 
	Template.CanBeBuilt = false;
	Template.TradingPostValue = 0;
	
	Template.fKnockbackDamageAmount = 4.0f;
	Template.fKnockbackDamageRadius = 0.0f;

	Template.DamageTypeTemplateName = 'Projectile_Conventional';
	
	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_PISTOL_LASER()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_PISTOL_LASER');
	Template.EquipSound = "Secondary_Weapon_Equip_Magnetic";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'pistol';
	Template.WeaponTech = 'magnetic';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Pistol_Laser";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 3;
	Template.RangeAccuracy = default.ABBA_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_PISTOL_LASER_BASEDAMAGE;
	Template.Aim = default.ABBA_PISTOL_LASER_AIM;
	Template.CritChance = default.ABBA_PISTOL_LASER_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_PISTOL_LASER_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_PISTOL_LASER_IENVIRONMENTDAMAGE;
	Template.bCanBeDodged = false;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 
	
	Template.InfiniteAmmo = true;

	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	//Template.Abilities.AddItem('PistolStandardShot');
	//Template.Abilities.AddItem('ABBDuplexFire');
	Template.Abilities.AddItem('ABBPistolCloseCombatSpecialist');
	Template.Abilities.AddItem('EasyHandling');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_PISTOL_LASER_CRITCHANCE);

	Template.SetAnimationNameForAbility('ABBDuplexFire', 'FF_FireMultiShotMagA');
	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotMagA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE2Pistol.WP_TLE2Pistol";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "LWSMG_CV.Meshes.SK_LWConvSMG_MagA", , "img:///UILibrary_SMG.conventional.LWConvSMG_MagA");
	//Template.AddDefaultAttachment('Optic', "LWSMG_CV.Meshes.SK_LWConvSMG_OpticA", , "img:///UILibrary_SMG.conventional.LWConvSMG_OpticA");
	//Template.AddDefaultAttachment('Stock', "LWSMG_CV.Meshes.SK_LWConvSMG_Stock");  // renamed to just 'Stock' when fixing seaming issues for TTP 52
	//Template.AddDefaultAttachment('StockB', "", , "img:///UILibrary_SMG.conventional.LWConvSMG_StockA");  // attach image to StockB so it gets replaced with ugprade
	//Template.AddDefaultAttachment('Trigger', "ConvAssaultRifle.Meshes.SM_ConvAssaultRifle_TriggerA", , "img:///UILibrary_SMG.conventional.LWConvSMG_TriggerA"); // re-use Assault Rifle trigger
	//Template.AddDefaultAttachment('Light', "ConvAttachments.Meshes.SM_ConvFlashLight"); //, , "img:///UILibrary_Common.ConvAssaultRifle.ConvAssault_LightA");  // re-use common conventional flashlight
//
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.bInfiniteItem = false; 
	Template.CanBeBuilt = true;
	Template.TradingPostValue = default.ABBA_PISTOL_LASER_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_PISTOL_LASER_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_PISTOL_LASER_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_PISTOL_LASER_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_PISTOL_LASER_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_PISTOL_LASER_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}
	
	Template.fKnockbackDamageAmount = 4.0f;
	Template.fKnockbackDamageRadius = 0.0f;

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 20;
	
	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_PISTOL_PLASMA()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_PISTOL_PLASMA');
	Template.EquipSound = "Secondary_Weapon_Equip_Magnetic";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'pistol';
	Template.WeaponTech = 'magnetic';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Pistol_Plasma";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 3;
	Template.RangeAccuracy = default.ABBA_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_PISTOL_PLASMA_BASEDAMAGE;
	Template.Aim = default.ABBA_PISTOL_PLASMA_AIM;
	Template.CritChance = default.ABBA_PISTOL_PLASMA_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_PISTOL_PLASMA_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_PISTOL_PLASMA_IENVIRONMENTDAMAGE;
	Template.bCanBeDodged = false;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 
	
	Template.InfiniteAmmo = true;

	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	//Template.Abilities.AddItem('PistolStandardShot');
	//Template.Abilities.AddItem('ABBDuplexFire');
	Template.Abilities.AddItem('ABBPistolDogpile');
	Template.Abilities.AddItem('EasyHandling');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_PISTOL_PLASMA_CRITCHANCE);
	Template.SetUIStatMarkup(class'XLocalizedData'.default.PierceLabel, eStat_ArmorPiercing, default.ABBA_PISTOL_PLASMA_BASEDAMAGE.Pierce);

	Template.SetAnimationNameForAbility('ABBDuplexFire', 'FF_FireMultiShotBeamA');
	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotBeamA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE3Pistol.WP_TLE3Pistol";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "LWSMG_CV.Meshes.SK_LWConvSMG_MagA", , "img:///UILibrary_SMG.conventional.LWConvSMG_MagA");
	//Template.AddDefaultAttachment('Optic', "LWSMG_CV.Meshes.SK_LWConvSMG_OpticA", , "img:///UILibrary_SMG.conventional.LWConvSMG_OpticA");
	//Template.AddDefaultAttachment('Stock', "LWSMG_CV.Meshes.SK_LWConvSMG_Stock");  // renamed to just 'Stock' when fixing seaming issues for TTP 52
	//Template.AddDefaultAttachment('StockB', "", , "img:///UILibrary_SMG.conventional.LWConvSMG_StockA");  // attach image to StockB so it gets replaced with ugprade
	//Template.AddDefaultAttachment('Trigger', "ConvAssaultRifle.Meshes.SM_ConvAssaultRifle_TriggerA", , "img:///UILibrary_SMG.conventional.LWConvSMG_TriggerA"); // re-use Assault Rifle trigger
	//Template.AddDefaultAttachment('Light', "ConvAttachments.Meshes.SM_ConvFlashLight"); //, , "img:///UILibrary_Common.ConvAssaultRifle.ConvAssault_LightA");  // re-use common conventional flashlight
//
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.bInfiniteItem = false; 
	Template.CanBeBuilt = true;
	Template.TradingPostValue = default.ABBA_PISTOL_PLASMA_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_PISTOL_PLASMA_REQUIRED_TECHS;

		for (i = 0; i < default.ABBA_PISTOL_PLASMA_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_PISTOL_PLASMA_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_PISTOL_PLASMA_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_PISTOL_PLASMA_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}
	
	Template.fKnockbackDamageAmount = 4.0f;
	Template.fKnockbackDamageRadius = 0.0f;

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 20;
	
	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_PISTOL_LASERM2()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_PISTOL_LASERM2');
	Template.EquipSound = "Secondary_Weapon_Equip_Beam";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'pistol';
	Template.WeaponTech = 'beam';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Pistol_Laser";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 5;
	Template.RangeAccuracy = default.ABBA_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_PISTOL_LASERM2_BASEDAMAGE;
	Template.Aim = default.ABBA_PISTOL_LASERM2_AIM;
	Template.CritChance = default.ABBA_PISTOL_LASERM2_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_PISTOL_LASERM2_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_PISTOL_LASERM2_IENVIRONMENTDAMAGE;
	Template.bCanBeDodged = false;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 
	
	Template.InfiniteAmmo = true;

	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	//Template.Abilities.AddItem('PistolStandardShot');
	//Template.Abilities.AddItem('ABBDuplexFire');
	Template.Abilities.AddItem('ABBPistolCloseCombatSpecialist');
	Template.Abilities.AddItem('EasyHandling');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_PISTOL_LASERM2_CRITCHANCE);

	Template.SetAnimationNameForAbility('ABBDuplexFire', 'FF_FireMultiShotMagA');
	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotMagA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE2Pistol.WP_TLE2Pistol";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "LWSMG_CV.Meshes.SK_LWConvSMG_MagA", , "img:///UILibrary_SMG.conventional.LWConvSMG_MagA");
	//Template.AddDefaultAttachment('Optic', "LWSMG_CV.Meshes.SK_LWConvSMG_OpticA", , "img:///UILibrary_SMG.conventional.LWConvSMG_OpticA");
	//Template.AddDefaultAttachment('Stock', "LWSMG_CV.Meshes.SK_LWConvSMG_Stock");  // renamed to just 'Stock' when fixing seaming issues for TTP 52
	//Template.AddDefaultAttachment('StockB', "", , "img:///UILibrary_SMG.conventional.LWConvSMG_StockA");  // attach image to StockB so it gets replaced with ugprade
	//Template.AddDefaultAttachment('Trigger', "ConvAssaultRifle.Meshes.SM_ConvAssaultRifle_TriggerA", , "img:///UILibrary_SMG.conventional.LWConvSMG_TriggerA"); // re-use Assault Rifle trigger
	//Template.AddDefaultAttachment('Light', "ConvAttachments.Meshes.SM_ConvFlashLight"); //, , "img:///UILibrary_Common.ConvAssaultRifle.ConvAssault_LightA");  // re-use common conventional flashlight
//
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.bInfiniteItem = false; 
	Template.CanBeBuilt = true;
	Template.TradingPostValue = default.ABBA_PISTOL_LASERM2_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_PISTOL_LASERM2_REQUIRED_TECHS;

	for (i = 0; i < default.ABBA_PISTOL_LASERM2_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_PISTOL_LASERM2_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_PISTOL_LASERM2_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_PISTOL_LASERM2_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}
	
	Template.fKnockbackDamageAmount = 4.0f;
	Template.fKnockbackDamageRadius = 0.0f;

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 40;
	
	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_PISTOL_PLASMAM2()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_PISTOL_PLASMAM2');
	Template.EquipSound = "Secondary_Weapon_Equip_Beam";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'pistol';
	Template.WeaponTech = 'beam';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Pistol_Plasma";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 3;
	Template.RangeAccuracy = default.ABBA_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_PISTOL_PLASMAM2_BASEDAMAGE;
	Template.Aim = default.ABBA_PISTOL_PLASMAM2_AIM;
	Template.CritChance = default.ABBA_PISTOL_PLASMAM2_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_PISTOL_PLASMAM2_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_PISTOL_PLASMAM2_IENVIRONMENTDAMAGE;
	Template.bCanBeDodged = false;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 
	
	Template.InfiniteAmmo = true;

	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	//Template.Abilities.AddItem('PistolStandardShot');
	//Template.Abilities.AddItem('ABBDuplexFire');
	Template.Abilities.AddItem('ABBPistolDogpile');
	Template.Abilities.AddItem('EasyHandling');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.PierceLabel, eStat_ArmorPiercing, default.ABBA_PISTOL_PLASMAM2_BASEDAMAGE.Pierce);

	Template.SetAnimationNameForAbility('ABBDuplexFire', 'FF_FireMultiShotBeamA');
	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotBeamA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE3Pistol.WP_TLE3Pistol";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "LWSMG_CV.Meshes.SK_LWConvSMG_MagA", , "img:///UILibrary_SMG.conventional.LWConvSMG_MagA");
	//Template.AddDefaultAttachment('Optic', "LWSMG_CV.Meshes.SK_LWConvSMG_OpticA", , "img:///UILibrary_SMG.conventional.LWConvSMG_OpticA");
	//Template.AddDefaultAttachment('Stock', "LWSMG_CV.Meshes.SK_LWConvSMG_Stock");  // renamed to just 'Stock' when fixing seaming issues for TTP 52
	//Template.AddDefaultAttachment('StockB', "", , "img:///UILibrary_SMG.conventional.LWConvSMG_StockA");  // attach image to StockB so it gets replaced with ugprade
	//Template.AddDefaultAttachment('Trigger', "ConvAssaultRifle.Meshes.SM_ConvAssaultRifle_TriggerA", , "img:///UILibrary_SMG.conventional.LWConvSMG_TriggerA"); // re-use Assault Rifle trigger
	//Template.AddDefaultAttachment('Light', "ConvAttachments.Meshes.SM_ConvFlashLight"); //, , "img:///UILibrary_Common.ConvAssaultRifle.ConvAssault_LightA");  // re-use common conventional flashlight
//
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.bInfiniteItem = false; 
	Template.CanBeBuilt = true;
	Template.TradingPostValue = default.ABBA_PISTOL_PLASMAM2_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_PISTOL_PLASMAM2_REQUIRED_TECHS;


		for (i = 0; i < default.ABBA_PISTOL_PLASMAM2_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_PISTOL_PLASMAM2_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_PISTOL_PLASMAM2_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_PISTOL_PLASMAM2_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}
	
	Template.fKnockbackDamageAmount = 4.0f;
	Template.fKnockbackDamageRadius = 0.0f;

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 40;
	
	return Template;
}