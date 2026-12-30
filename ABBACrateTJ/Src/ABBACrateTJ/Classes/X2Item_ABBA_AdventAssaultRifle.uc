class X2Item_ABBA_AdventAssaultRifle extends X2Item_DefaultWeapons config(ABBA_AdventAssaultRifle_Options);

// Variables from config - GameData_WeaponData.ini
// ***** Damage arrays for attack actions  *****

var config WeaponDamageValue ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_ASSAULTRIFLE_BEAM_BASEDAMAGE;

var config array<int> ABBA_ADVENT_ASSAULTRIFLE_RANGE;

// ***** Core properties and variables for weapons *****
var config int ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_AIM;
var config int ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_CRITCHANCE;
var config int ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_ICLIPSIZE;
var config int ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_ISOUNDRANGE;
var config int ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_UPGRADESLOTS;
var config name ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_TECHTIER;

var config int ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_AIM;
var config int ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_CRITCHANCE;
var config int ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_ICLIPSIZE;
var config int ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_ISOUNDRANGE;
var config int ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_UPGRADESLOTS;
var config name ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_TECHTIER;

var config int ABBA_ADVENT_ASSAULTRIFLE_BEAM_AIM;
var config int ABBA_ADVENT_ASSAULTRIFLE_BEAM_CRITCHANCE;
var config int ABBA_ADVENT_ASSAULTRIFLE_BEAM_ICLIPSIZE;
var config int ABBA_ADVENT_ASSAULTRIFLE_BEAM_ISOUNDRANGE;
var config int ABBA_ADVENT_ASSAULTRIFLE_BEAM_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_ASSAULTRIFLE_BEAM_UPGRADESLOTS;
var config name ABBA_ADVENT_ASSAULTRIFLE_BEAM_TECHTIER;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_ASSAULTRIFLE_Conventional());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_ASSAULTRIFLE_Magnetic());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_ASSAULTRIFLE_Beam());
	
	return Weapons;
}

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_ASSAULTRIFLE_Conventional()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_ASSAULTRIFLE_CV');
	Template.EquipSound = "Conventional_Weapon_Equip";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'bullpup';
	Template.WeaponTech = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_TECHTIER;
	Template.strImage = "img:///UILibrary_Common.AlienWeapons.AdventAssaultRifle";  
	Template.WeaponPanelImage = "_ConventionalRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.Tier = 2;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_ASSAULTRIFLE_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_AIM;
	Template.CritChance = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_ADVENT_ASSAULTRIFLE_CONVENTIONAL_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('Reload');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('F_DisablingShot');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_AssaultRifle_MG_Advent";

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

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_ASSAULTRIFLE_Magnetic()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_ASSAULTRIFLE_MG');

	Template.WeaponCat = 'bullpup';
	Template.WeaponTech = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_TECHTIER;
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///UILibrary_Common.AlienWeapons.AdventAssaultRifle";  
	Template.WeaponPanelImage = "_MagneticRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Magnetic_Weapon_Equip";
	Template.Tier = 4;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_ASSAULTRIFLE_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_AIM;
	Template.CritChance = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_ADVENT_ASSAULTRIFLE_MAGNETIC_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('Reload');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('F_DisablingShot');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_AssaultRifle_MG_Advent";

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

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_ASSAULTRIFLE_Beam()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_ASSAULTRIFLE_BM');

	Template.WeaponCat = 'bullpup';
	Template.WeaponTech = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_TECHTIER;
	Template.ItemCat = 'weapon';
	Template.strImage = "img:///UILibrary_Common.AlienWeapons.AdventAssaultRifle";  
	Template.WeaponPanelImage = "_BeamRifle";                       // used by the UI. Probably determines iconview of the weapon.
	Template.EquipSound = "Beam_Weapon_Equip";
	Template.Tier = 5;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_ASSAULTRIFLE_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_AIM;
	Template.CritChance = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_IENVIRONMENTDAMAGE;

	Template.NumUpgradeSlots = default.ABBA_ADVENT_ASSAULTRIFLE_BEAM_UPGRADESLOTS; 
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('StandardShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('Reload');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('F_DisablingShot');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_AssaultRifle_MG_Advent";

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
