class X2Item_ABBA_Shotgun extends X2Item_DefaultWeapons config(ABBA_Shotgun_Options);

//�Variables�from�config�-�GameData_WeaponData.ini
//�*****�Damage�arrays�for�attack�actions��*****

var config WeaponDamageValue ABBA_SHOTGUN_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_SHOTGUN_LASER_BASEDAMAGE;
var config WeaponDamageValue ABBA_SHOTGUN_PLASMA_BASEDAMAGE;
var config WeaponDamageValue ABBA_SHOTGUN_LASERM2_BASEDAMAGE;
var config WeaponDamageValue ABBA_SHOTGUN_PLASMAM2_BASEDAMAGE;

var config array<int> ABBA_SHOTGUN_RANGE;
var config array<int> ABBA_COACHGUN_RANGE;

//�*****�Core properties and variables�for�weapons�*****
var config int ABBA_SHOTGUN_CONVENTIONAL_AIM;
var config int ABBA_SHOTGUN_CONVENTIONAL_CRITCHANCE;
var config int ABBA_SHOTGUN_CONVENTIONAL_ICLIPSIZE;
var config int ABBA_SHOTGUN_CONVENTIONAL_ISOUNDRANGE;
var config int ABBA_SHOTGUN_CONVENTIONAL_IENVIRONMENTDAMAGE;
var config int ABBA_SHOTGUN_CONVENTIONAL_UPGRADESLOTS;

var config int ABBA_SHOTGUN_LASER_AIM;
var config int ABBA_SHOTGUN_LASER_CRITCHANCE;
var config int ABBA_SHOTGUN_LASER_ICLIPSIZE;
var config int ABBA_SHOTGUN_LASER_ISOUNDRANGE;
var config int ABBA_SHOTGUN_LASER_IENVIRONMENTDAMAGE;
var config int ABBA_SHOTGUN_LASER_UPGRADESLOTS;

var config int ABBA_SHOTGUN_LASER_BLACKMARKET_VALUE;
var config array<name> ABBA_SHOTGUN_LASER_REQUIRED_TECHS;
var config array<name> ABBA_SHOTGUN_LASER_BUILD_COST_TYPE;
var config array<int> ABBA_SHOTGUN_LASER_BUILD_COST_QUANTITY;

var config int ABBA_SHOTGUN_PLASMA_AIM;
var config int ABBA_SHOTGUN_PLASMA_CRITCHANCE;
var config int ABBA_SHOTGUN_PLASMA_ICLIPSIZE;
var config int ABBA_SHOTGUN_PLASMA_ISOUNDRANGE;
var config int ABBA_SHOTGUN_PLASMA_IENVIRONMENTDAMAGE;
var config int ABBA_SHOTGUN_PLASMA_UPGRADESLOTS;

var config int ABBA_SHOTGUN_PLASMA_BLACKMARKET_VALUE;
var config array<name> ABBA_SHOTGUN_PLASMA_REQUIRED_TECHS;
var config array<name> ABBA_SHOTGUN_PLASMA_BUILD_COST_TYPE;
var config array<int> ABBA_SHOTGUN_PLASMA_BUILD_COST_QUANTITY;

var config int ABBA_SHOTGUN_LASERM2_AIM;
var config int ABBA_SHOTGUN_LASERM2_CRITCHANCE;
var config int ABBA_SHOTGUN_LASERM2_ICLIPSIZE;
var config int ABBA_SHOTGUN_LASERM2_ISOUNDRANGE;
var config int ABBA_SHOTGUN_LASERM2_IENVIRONMENTDAMAGE;
var config int ABBA_SHOTGUN_LASERM2_UPGRADESLOTS;

var config int ABBA_SHOTGUN_LASERM2_BLACKMARKET_VALUE;
var config array<name> ABBA_SHOTGUN_LASERM2_REQUIRED_TECHS;
var config array<name> ABBA_SHOTGUN_LASERM2_BUILD_COST_TYPE;
var config array<int> ABBA_SHOTGUN_LASERM2_BUILD_COST_QUANTITY;

var config int ABBA_SHOTGUN_PLASMAM2_AIM;
var config int ABBA_SHOTGUN_PLASMAM2_CRITCHANCE;
var config int ABBA_SHOTGUN_PLASMAM2_ICLIPSIZE;
var config int ABBA_SHOTGUN_PLASMAM2_ISOUNDRANGE;
var config int ABBA_SHOTGUN_PLASMAM2_IENVIRONMENTDAMAGE;
var config int ABBA_SHOTGUN_PLASMAM2_UPGRADESLOTS;

var config int ABBA_SHOTGUN_PLASMAM2_BLACKMARKET_VALUE;
var config array<name> ABBA_SHOTGUN_PLASMAM2_REQUIRED_TECHS;
var config array<name> ABBA_SHOTGUN_PLASMAM2_BUILD_COST_TYPE;
var config array<int> ABBA_SHOTGUN_PLASMAM2_BUILD_COST_QUANTITY;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_SHOTGUN_Conventional());
	Weapons.AddItem(CreateTemplate_ABBA_SHOTGUN_Laser());
	Weapons.AddItem(CreateTemplate_ABBA_SHOTGUN_Plasma());
	Weapons.AddItem(CreateTemplate_ABBA_SHOTGUN_LaserM2());
	Weapons.AddItem(CreateTemplate_ABBA_SHOTGUN_PlasmaM2());
	
	return Weapons;
}

static function X2DataTemplate CreateTemplate_ABBA_SHOTGUN_Conventional()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_SHOTGUN_CV');
	Template.EquipSound = "Conventional_Weapon_Equip";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'shotgun';
	Template.WeaponTech = 'conventional';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Shotgun_Base";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 0;

	Template.RangeAccuracy = default.ABBA_COACHGUN_RANGE;
	Template.BaseDamage = default.ABBA_SHOTGUN_CONVENTIONAL_BASEDAMAGE;
	Template.Aim = default.ABBA_SHOTGUN_CONVENTIONAL_AIM;
	Template.CritChance = default.ABBA_SHOTGUN_CONVENTIONAL_CRITCHANCE;
	Template.iClipSize = default.ABBA_SHOTGUN_CONVENTIONAL_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_SHOTGUN_CONVENTIONAL_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_SHOTGUN_CONVENTIONAL_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_SHOTGUN_CONVENTIONAL_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	//Template.Abilities.AddItem('Overwatch');
	//Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('SingleReload');
	Template.Abilities.AddItem('ABBBothBarrels');
	Template.Abilities.AddItem('HotLoadAmmo');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE1Shotgun.WP_TLE1Shotgun";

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

static function X2DataTemplate CreateTemplate_ABBA_SHOTGUN_Laser()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_SHOTGUN_LASER');

	Template.WeaponCat = 'shotgun';
	Template.WeaponTech = 'magnetic';
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Shotgun_Laser_Base";  
	Template.WeaponPanelImage = "_MagneticRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Magnetic_Weapon_Equip";
	Template.Tier = 3;

	Template.RangeAccuracy = default.ABBA_SHOTGUN_RANGE;
	Template.BaseDamage = default.ABBA_SHOTGUN_LASER_BASEDAMAGE;
	Template.Aim = default.ABBA_SHOTGUN_LASER_AIM;
	Template.CritChance = default.ABBA_SHOTGUN_LASER_CRITCHANCE;
	Template.iClipSize = default.ABBA_SHOTGUN_LASER_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_SHOTGUN_LASER_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_SHOTGUN_LASER_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_SHOTGUN_LASER_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('SingleReload');
	Template.Abilities.AddItem('FullReload');
	Template.Abilities.AddItem('HotLoadAmmo');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_SHOTGUN_LASER_CRITCHANCE);
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE2Shotgun.WP_TLE2Shotgun";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_MagA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_MagA"); 
	//Template.AddDefaultAttachment('Optic', "LWSMG_MG.Meshes.SK_LWMagSMG_OpticA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_OpticA");
	////turn off SuppressorA, as it is built in to the base mesh now
	////Template.AddDefaultAttachment('Suppressor', "LWSMG_MG.Meshes.SK_LWMagSMG_SuppressorA"); //, , "img://UILibrary_SMG.magnetic.LWMagSMG_SuppressorA"); // included with base
	//Template.AddDefaultAttachment('Reargrip', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_ReargripA", , /* included with TriggerA */);
	//Template.AddDefaultAttachment('Stock', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_StockA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_StockA");
	//Template.AddDefaultAttachment('Trigger', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_TriggerA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_TriggerA");
	//Template.AddDefaultAttachment('Light', "LWSMG_MG.Meshes.SK_MagFlashLight");  // alternative -- use mag flashlight, unused in base-game, converted to skeletal mesh
//
	Template.iPhysicsImpulse = 5;
	
	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_SHOTGUN_LASER_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_SHOTGUN_LASER_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_SHOTGUN_LASER_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_SHOTGUN_LASER_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_SHOTGUN_LASER_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_SHOTGUN_LASER_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 20;

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_SHOTGUN_Plasma()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_SHOTGUN_PLASMA');

	Template.WeaponCat = 'shotgun';
	Template.WeaponTech = 'magnetic';
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Shotgun_Plasma_Base";  
	Template.WeaponPanelImage = "_MagneticRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Magnetic_Weapon_Equip";
	Template.Tier = 3;

	Template.RangeAccuracy = default.ABBA_COACHGUN_RANGE;
	Template.BaseDamage = default.ABBA_SHOTGUN_PLASMA_BASEDAMAGE;
	Template.Aim = default.ABBA_SHOTGUN_PLASMA_AIM;
	Template.CritChance = default.ABBA_SHOTGUN_PLASMA_CRITCHANCE;
	Template.iClipSize = default.ABBA_SHOTGUN_PLASMA_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_SHOTGUN_PLASMA_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_SHOTGUN_PLASMA_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_SHOTGUN_PLASMA_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	//Template.Abilities.AddItem('Overwatch');
	//Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('SingleReload');
	Template.Abilities.AddItem('ABBBothBarrels');
	Template.Abilities.AddItem('HotLoadAmmo');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE3Shotgun.WP_TLE3Shotgun";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_MagA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_MagA"); 
	//Template.AddDefaultAttachment('Optic', "LWSMG_MG.Meshes.SK_LWMagSMG_OpticA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_OpticA");
	////turn off SuppressorA, as it is built in to the base mesh now
	////Template.AddDefaultAttachment('Suppressor', "LWSMG_MG.Meshes.SK_LWMagSMG_SuppressorA"); //, , "img://UILibrary_SMG.magnetic.LWMagSMG_SuppressorA"); // included with base
	//Template.AddDefaultAttachment('Reargrip', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_ReargripA", , /* included with TriggerA */);
	//Template.AddDefaultAttachment('Stock', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_StockA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_StockA");
	//Template.AddDefaultAttachment('Trigger', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_TriggerA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_TriggerA");
	//Template.AddDefaultAttachment('Light', "LWSMG_MG.Meshes.SK_MagFlashLight");  // alternative -- use mag flashlight, unused in base-game, converted to skeletal mesh
//
	Template.iPhysicsImpulse = 5;
	
	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_SHOTGUN_PLASMA_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_SHOTGUN_PLASMA_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_SHOTGUN_PLASMA_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_SHOTGUN_PLASMA_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_SHOTGUN_PLASMA_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_SHOTGUN_PLASMA_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 20;

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_SHOTGUN_LaserM2()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_SHOTGUN_LASERM2');

	Template.WeaponCat = 'shotgun';
	Template.WeaponTech = 'beam';
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Shotgun_Laser_Base";  
	Template.WeaponPanelImage = "_MagneticRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Beam_Weapon_Equip";
	Template.Tier = 5;

	Template.RangeAccuracy = default.ABBA_SHOTGUN_RANGE;
	Template.BaseDamage = default.ABBA_SHOTGUN_LASERM2_BASEDAMAGE;
	Template.Aim = default.ABBA_SHOTGUN_LASERM2_AIM;
	Template.CritChance = default.ABBA_SHOTGUN_LASERM2_CRITCHANCE;
	Template.iClipSize = default.ABBA_SHOTGUN_LASERM2_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_SHOTGUN_LASERM2_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_SHOTGUN_LASERM2_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_SHOTGUN_LASERM2_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('SingleReload');
	Template.Abilities.AddItem('FullReload');
	Template.Abilities.AddItem('HotLoadAmmo');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_SHOTGUN_LASERM2_CRITCHANCE);
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE2Shotgun.WP_TLE2Shotgun";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_MagA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_MagA"); 
	//Template.AddDefaultAttachment('Optic', "LWSMG_MG.Meshes.SK_LWMagSMG_OpticA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_OpticA");
	////turn off SuppressorA, as it is built in to the base mesh now
	////Template.AddDefaultAttachment('Suppressor', "LWSMG_MG.Meshes.SK_LWMagSMG_SuppressorA"); //, , "img://UILibrary_SMG.magnetic.LWMagSMG_SuppressorA"); // included with base
	//Template.AddDefaultAttachment('Reargrip', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_ReargripA", , /* included with TriggerA */);
	//Template.AddDefaultAttachment('Stock', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_StockA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_StockA");
	//Template.AddDefaultAttachment('Trigger', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_TriggerA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_TriggerA");
	//Template.AddDefaultAttachment('Light', "LWSMG_MG.Meshes.SK_MagFlashLight");  // alternative -- use mag flashlight, unused in base-game, converted to skeletal mesh
//
	Template.iPhysicsImpulse = 5;
	
	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_SHOTGUN_LASERM2_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_SHOTGUN_LASERM2_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_SHOTGUN_LASERM2_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_SHOTGUN_LASERM2_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_SHOTGUN_LASERM2_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_SHOTGUN_LASERM2_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 40;

	return Template;
}


defaultproperties
{
	bShouldCreateDifficultyVariants = true
}

static function X2DataTemplate CreateTemplate_ABBA_SHOTGUN_PlasmaM2()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_SHOTGUN_PLASMAM2');

	Template.WeaponCat = 'shotgun';
	Template.WeaponTech = 'beam';
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Shotgun_Plasma_Base";  
	Template.WeaponPanelImage = "_MagneticRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Beam_Weapon_Equip";
	Template.Tier = 5;

	Template.RangeAccuracy = default.ABBA_COACHGUN_RANGE;
	Template.BaseDamage = default.ABBA_SHOTGUN_PLASMAM2_BASEDAMAGE;
	Template.Aim = default.ABBA_SHOTGUN_PLASMAM2_AIM;
	Template.CritChance = default.ABBA_SHOTGUN_PLASMAM2_CRITCHANCE;
	Template.iClipSize = default.ABBA_SHOTGUN_PLASMAM2_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_SHOTGUN_PLASMAM2_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_SHOTGUN_PLASMAM2_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_SHOTGUN_PLASMAM2_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	//Template.Abilities.AddItem('Overwatch');
	//Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('SingleReload');
	Template.Abilities.AddItem('ABBBothBarrels');
	Template.Abilities.AddItem('HotLoadAmmo');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE3Shotgun.WP_TLE3Shotgun";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_MagA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_MagA"); 
	//Template.AddDefaultAttachment('Optic', "LWSMG_MG.Meshes.SK_LWMagSMG_OpticA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_OpticA");
	////turn off SuppressorA, as it is built in to the base mesh now
	////Template.AddDefaultAttachment('Suppressor', "LWSMG_MG.Meshes.SK_LWMagSMG_SuppressorA"); //, , "img://UILibrary_SMG.magnetic.LWMagSMG_SuppressorA"); // included with base
	//Template.AddDefaultAttachment('Reargrip', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_ReargripA", , /* included with TriggerA */);
	//Template.AddDefaultAttachment('Stock', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_StockA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_StockA");
	//Template.AddDefaultAttachment('Trigger', "MagAssaultRifle.Meshes.SM_MagAssaultRifle_TriggerA", , "img:///UILibrary_SMG.magnetic.LWMagSMG_TriggerA");
	//Template.AddDefaultAttachment('Light', "LWSMG_MG.Meshes.SK_MagFlashLight");  // alternative -- use mag flashlight, unused in base-game, converted to skeletal mesh
//
	Template.iPhysicsImpulse = 5;
	
	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_SHOTGUN_PLASMAM2_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_SHOTGUN_PLASMAM2_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_SHOTGUN_PLASMAM2_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_SHOTGUN_PLASMAM2_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_SHOTGUN_PLASMAM2_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_SHOTGUN_PLASMAM2_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 40;

	return Template;
}