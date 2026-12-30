class X2Item_ABBA_AdventPistol extends X2Item_DefaultWeapons config(ABBA_AdventPistol_Options);

// Variables from config - GameData_WeaponData.ini
// ***** Damage arrays for attack actions  *****

var config WeaponDamageValue ABBA_ADVENT_PISTOL_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_PISTOL_MAGNETIC_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_PISTOL_BEAM_BASEDAMAGE;

var config array<int> ABBA_ADVENT_PISTOL_RANGE;

// ***** Core properties and variables for weapons *****
var config int ABBA_ADVENT_PISTOL_CONVENTIONAL_AIM;
var config int ABBA_ADVENT_PISTOL_CONVENTIONAL_CRITCHANCE;
var config int ABBA_ADVENT_PISTOL_CONVENTIONAL_ISOUNDRANGE;
var config int ABBA_ADVENT_PISTOL_CONVENTIONAL_IENVIRONMENTDAMAGE;
var config name ABBA_ADVENT_PISTOL_CONVENTIONAL_TECHTIER;

var config int ABBA_ADVENT_PISTOL_MAGNETIC_AIM;
var config int ABBA_ADVENT_PISTOL_MAGNETIC_CRITCHANCE;
var config int ABBA_ADVENT_PISTOL_MAGNETIC_ISOUNDRANGE;
var config int ABBA_ADVENT_PISTOL_MAGNETIC_IENVIRONMENTDAMAGE;
var config name ABBA_ADVENT_PISTOL_MAGNETIC_TECHTIER;

var config int ABBA_ADVENT_PISTOL_BEAM_AIM;
var config int ABBA_ADVENT_PISTOL_BEAM_CRITCHANCE;
var config int ABBA_ADVENT_PISTOL_BEAM_ISOUNDRANGE;
var config int ABBA_ADVENT_PISTOL_BEAM_IENVIRONMENTDAMAGE;
var config name ABBA_ADVENT_PISTOL_BEAM_TECHTIER;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_PISTOL_Conventional());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_PISTOL_Magnetic());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_PISTOL_Beam());
	
	return Weapons;
}

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_PISTOL_Conventional()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_PISTOL_CV');
	Template.EquipSound = "Secondary_Weapon_Equip_Conventional";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'pistol';
	Template.WeaponTech = default.ABBA_ADVENT_PISTOL_CONVENTIONAL_TECHTIER;
	Template.strImage = "img:///NewAdventWeapons.UI_AdvPistol";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 2;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));
	Template.bCanBeDodged = false;
	Template.RangeAccuracy = default.ABBA_ADVENT_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_PISTOL_CONVENTIONAL_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_PISTOL_CONVENTIONAL_AIM;
	Template.CritChance = default.ABBA_ADVENT_PISTOL_CONVENTIONAL_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_ADVENT_PISTOL_CONVENTIONAL_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_PISTOL_CONVENTIONAL_IENVIRONMENTDAMAGE;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 
	
	Template.OverwatchActionPoint = class'X2CharacterTemplateManager'.default.PistolOverwatchReserveActionPoint;
	Template.InfiniteAmmo = true;

	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	Template.Abilities.AddItem('PistolStandardShot');
	Template.Abilities.AddItem('ABBSureShot');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotMagA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_Pistol_MG_Advent";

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
	Template.CanBeBuilt = false;
	Template.TradingPostValue = 10;

	Template.RewardDecks.AddItem('T1AdventWeaponLoot');
	
	Template.fKnockbackDamageAmount = 4.0f;
	Template.fKnockbackDamageRadius = 0.0f;

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';
	
	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_PISTOL_Magnetic()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_PISTOL_MG');

	Template.WeaponCat = 'pistol';
	Template.WeaponTech = default.ABBA_ADVENT_PISTOL_MAGNETIC_TECHTIER;
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///NewAdventWeapons.UI_AdvPistol";  
	Template.WeaponPanelImage = "_MagneticRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Secondary_Weapon_Equip_Magnetic";
	Template.Tier = 4;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));
	Template.bCanBeDodged = false;
	Template.RangeAccuracy = default.ABBA_ADVENT_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_PISTOL_MAGNETIC_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_PISTOL_MAGNETIC_AIM;
	Template.CritChance = default.ABBA_ADVENT_PISTOL_MAGNETIC_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_ADVENT_PISTOL_MAGNETIC_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_PISTOL_MAGNETIC_IENVIRONMENTDAMAGE;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 

	Template.OverwatchActionPoint = class'X2CharacterTemplateManager'.default.PistolOverwatchReserveActionPoint;
	Template.InfiniteAmmo = true;
	
	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	Template.Abilities.AddItem('PistolStandardShot');
	Template.Abilities.AddItem('ABBSureShot');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotMagA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_Pistol_MG_Advent";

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
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 20;

	Template.RewardDecks.AddItem('T2AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_PISTOL_Beam()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_PISTOL_BM');

	Template.WeaponCat = 'pistol';
	Template.WeaponTech = default.ABBA_ADVENT_PISTOL_BEAM_TECHTIER;
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///NewAdventWeapons.UI_AdvPistol";  
	Template.WeaponPanelImage = "_BeamRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Secondary_Weapon_Equip_Beam";
	Template.Tier = 5;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));
	Template.bCanBeDodged = false;
	Template.RangeAccuracy = default.ABBA_ADVENT_PISTOL_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_PISTOL_BEAM_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_PISTOL_BEAM_AIM;
	Template.CritChance = default.ABBA_ADVENT_PISTOL_BEAM_CRITCHANCE;
	Template.iClipSize = 99;
	Template.iSoundRange = default.ABBA_ADVENT_PISTOL_BEAM_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_PISTOL_BEAM_IENVIRONMENTDAMAGE;

	Template.bHideClipSizeStat = true;

	Template.NumUpgradeSlots = 0; 

	Template.OverwatchActionPoint = class'X2CharacterTemplateManager'.default.PistolOverwatchReserveActionPoint;
	Template.InfiniteAmmo = true;
	
	Template.InventorySlot = eInvSlot_SecondaryWeapon;
	Template.Abilities.AddItem('PistolStandardShot');
	Template.Abilities.AddItem('ABBSureShot');
	Template.Abilities.AddItem('PistolOverwatch');
	Template.Abilities.AddItem('PistolOverwatchShot');
	Template.Abilities.AddItem('PistolReturnFire');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('Reload');

	Template.SetAnimationNameForAbility('FanFire', 'FF_FireMultiShotMagA');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_Pistol_MG_Advent";

	//Parameters are : 	AttachSocket, UIArmoryCameraPointTag, MeshName, ProjectileName, MatchWeaponTemplate, AttachToPawn, IconName, InventoryIconName, InventoryCategoryIcon, ValidateAttachmentFn
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';
	//Template.AddDefaultAttachment('Mag', "BeamAssaultRifle.Meshes.SM_BeamAssaultRifle_MagA", , "img:///UILibrary_SMG.Beam.LWBeamSMG_MagA");
	////Template.AddDefaultAttachment('Suppressor', "LWSMG_BM.Meshes.SM_LWBeamSMG_SuppressorA", , "img:///UILibrary_Common.UI_BeamAssaultRifle.BeamAssaultRifle_SupressorA");
	//Template.AddDefaultAttachment('Core', "LWSMG_BM.Meshes.SK_LWBeamSMG_CoreB", , "img:///UILibrary_SMG.Beam.LWBeamSMG_CoreA");
	//Template.AddDefaultAttachment('HeatSink', "LWSMG_BM.Meshes.SK_LWBeamSMG_HeatsinkA", , "img:///UILibrary_SMG.Beam.LWBeamSMG_HeatsinkA");
	//Template.AddDefaultAttachment('Light', "BeamAttachments.Meshes.BeamFlashLight");
//
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 30;

	Template.RewardDecks.AddItem('T3AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}


defaultproperties
{
	bShouldCreateDifficultyVariants = true
}