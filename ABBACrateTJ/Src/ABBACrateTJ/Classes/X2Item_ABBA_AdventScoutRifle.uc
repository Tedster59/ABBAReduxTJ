class X2Item_ABBA_AdventScoutRifle extends X2Item_DefaultWeapons config(ABBA_AdventScoutRifle_Options);

var config WeaponDamageValue ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_SCOUTRIFLE_BEAM_BASEDAMAGE;

var config array<int> ABBA_ADVENT_SCOUTRIFLE_RANGE;

var config int ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_AIM;
var config int ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_CRITCHANCE;
var config int ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_ICLIPSIZE;
var config int ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_ISOUNDRANGE;
var config int ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_UPGRADESLOTS;
var config name ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_TECHTIER;

var config int ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_AIM;
var config int ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_CRITCHANCE;
var config int ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_ICLIPSIZE;
var config int ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_ISOUNDRANGE;
var config int ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_UPGRADESLOTS;
var config name ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_TECHTIER;

var config int ABBA_ADVENT_SCOUTRIFLE_BEAM_AIM;
var config int ABBA_ADVENT_SCOUTRIFLE_BEAM_CRITCHANCE;
var config int ABBA_ADVENT_SCOUTRIFLE_BEAM_ICLIPSIZE;
var config int ABBA_ADVENT_SCOUTRIFLE_BEAM_ISOUNDRANGE;
var config int ABBA_ADVENT_SCOUTRIFLE_BEAM_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_SCOUTRIFLE_BEAM_UPGRADESLOTS;
var config name ABBA_ADVENT_SCOUTRIFLE_BEAM_TECHTIER;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_SCOUTRIFLE_Conventional());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_SCOUTRIFLE_Magnetic());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_SCOUTRIFLE_Beam());

	return Weapons;
}


static function X2DataTemplate CreateTemplate_ABBA_ADVENT_ScoutRifle_Conventional()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_ScoutRifle_CV');
	Template.WeaponPanelImage = "_ConventionalSniperRifle";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'sniper_rifle';
	Template.WeaponTech = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_TECHTIER;
	Template.strImage = "img:///NewAdventWeapons.UI_AdvSniperRifle";
	Template.EquipSound = "Conventional_Weapon_Equip";
	Template.Tier = 2;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_SCOUTRIFLE_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_AIM;
	Template.CritChance = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_IENVIRONMENTDAMAGE;
	Template.NumUpgradeSlots = default.ABBA_ADVENT_SCOUTRIFLE_CONVENTIONAL_UPGRADESLOTS;
	Template.iTypicalActionCost = 2;

	Template.bIsLargeWeapon = true;
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBReposition');
	Template.Abilities.AddItem('SnapShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('Reload');
	Template.Abilities.AddItem('HotLoadAmmo');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_SniperRifle_MG_Advent";
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Sniper';
	//Template.AddDefaultAttachment('Mag', "ConvSniper.Meshes.SM_ConvSniper_MagA", , "img:///UILibrary_Common.ConvSniper.ConvSniper_MagA");
	//Template.AddDefaultAttachment('Optic', "ConvSniper.Meshes.SM_ConvSniper_OpticA", , "img:///UILibrary_Common.ConvSniper.ConvSniper_OpticA");
	//Template.AddDefaultAttachment('Reargrip', "ConvSniper.Meshes.SM_ConvSniper_ReargripA" /*REARGRIP INCLUDED IN TRIGGER IMAGE*/);
	//Template.AddDefaultAttachment('Stock', "ConvSniper.Meshes.SM_ConvSniper_StockA", , "img:///UILibrary_Common.ConvSniper.ConvSniper_StockA");
	//Template.AddDefaultAttachment('Suppressor', "ConvSniper.Meshes.SM_ConvSniper_SuppressorA", , "img:///UILibrary_Common.ConvSniper.ConvSniper_SuppressorA");
	//Template.AddDefaultAttachment('Trigger', "ConvSniper.Meshes.SM_ConvSniper_TriggerA", , "img:///UILibrary_Common.ConvSniper.ConvSniper_TriggerA");
	//Template.AddDefaultAttachment('Light', "ConvAttachments.Meshes.SM_ConvFlashLight");
//
	// Template.SetUIStatMarkup(class'XLocalizedData'.default.PierceLabel, eStat_ArmorPiercing, default.SCOUTRIFLE_CONVENTIONAL_BASEDAMAGE.PIERCE);

	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 10;

	Template.RewardDecks.AddItem('T1AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_ScoutRifle_Magnetic()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_ScoutRifle_MG');
	Template.WeaponPanelImage = "_MagneticSniperRifle";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'sniper_rifle';
	Template.WeaponTech = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_TECHTIER;
	Template.strImage = "img:///NewAdventWeapons.UI_AdvSniperRifle";
	Template.EquipSound = "Magnetic_Weapon_Equip";
	Template.Tier = 4;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_SCOUTRIFLE_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_AIM;
	Template.CritChance = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_IENVIRONMENTDAMAGE;
	Template.NumUpgradeSlots = default.ABBA_ADVENT_SCOUTRIFLE_MAGNETIC_UPGRADESLOTS;
	Template.iTypicalActionCost = 2;

	Template.bIsLargeWeapon = true;
	
	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBReposition');
	Template.Abilities.AddItem('SnapShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('Reload');
	Template.Abilities.AddItem('HotLoadAmmo');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_SniperRifle_MG_Advent";
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Sniper';
	//Template.AddDefaultAttachment('Mag', "MagSniper.Meshes.SM_MagSniper_MagA", , "img:///UILibrary_Common.UI_MagSniper.MagSniper_MagA");
	//Template.AddDefaultAttachment('Optic', "MagSniper.Meshes.SM_MagSniper_OpticA", , "img:///UILibrary_Common.UI_MagSniper.MagSniper_OpticA");
	//Template.AddDefaultAttachment('Reargrip',   "MagSniper.Meshes.SM_MagSniper_ReargripA" /* image included in TriggerA */);
	//Template.AddDefaultAttachment('Stock', "MagSniper.Meshes.SM_MagSniper_StockA", , "img:///UILibrary_Common.UI_MagSniper.MagSniper_StockA");
	//Template.AddDefaultAttachment('Suppressor', "MagSniper.Meshes.SM_MagSniper_SuppressorA", , "img:///UILibrary_Common.UI_MagSniper.MagSniper_SuppressorA");
	//Template.AddDefaultAttachment('Trigger', "MagSniper.Meshes.SM_MagSniper_TriggerA", , "img:///UILibrary_Common.UI_MagSniper.MagSniper_TriggerA");
	//Template.AddDefaultAttachment('Light', "ConvAttachments.Meshes.SM_ConvFlashLight");
//
	// Template.SetUIStatMarkup(class'XLocalizedData'.default.PierceLabel, eStat_ArmorPiercing, default.SCOUTRIFLE_MAGNETIC_BASEDAMAGE.PIERCE);
	
	Template.iPhysicsImpulse = 5;

	Template.CanBeBuilt = false;
	Template.StartingItem = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 20;

	Template.RewardDecks.AddItem('T2AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_ScoutRifle_Beam()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_ScoutRifle_BM');
	Template.WeaponPanelImage = "_BeamSniperRifle";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'sniper_rifle';
	Template.WeaponTech = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_TECHTIER;
	Template.strImage = "img:///NewAdventWeapons.UI_AdvSniperRifle";
	Template.EquipSound = "Beam_Weapon_Equip";
	Template.Tier = 5;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_SCOUTRIFLE_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_AIM;
	Template.CritChance = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_IENVIRONMENTDAMAGE;
	Template.NumUpgradeSlots = default.ABBA_ADVENT_SCOUTRIFLE_BEAM_UPGRADESLOTS;
	Template.iTypicalActionCost = 2;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBReposition');
	Template.Abilities.AddItem('SnapShot');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('Reload');
	Template.Abilities.AddItem('HotLoadAmmo');
	
	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_SniperRifle_MG_Advent";
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Sniper';
	//Template.AddDefaultAttachment('Optic', "BeamSniper.Meshes.SM_BeamSniper_OpticA", , "img:///UILibrary_Common.UI_BeamSniper.BeamSniper_OpticA");
	//Template.AddDefaultAttachment('Mag', "BeamSniper.Meshes.SM_BeamSniper_MagA", , "img:///UILibrary_Common.UI_BeamSniper.BeamSniper_MagA");
	//Template.AddDefaultAttachment('Suppressor', "BeamSniper.Meshes.SM_BeamSniper_SuppressorA", , "img:///UILibrary_Common.UI_BeamSniper.BeamSniper_SupressorA");
	//Template.AddDefaultAttachment('Core', "BeamSniper.Meshes.SM_BeamSniper_CoreA", , "img:///UILibrary_Common.UI_BeamSniper.BeamSniper_CoreA");
	//Template.AddDefaultAttachment('HeatSink', "BeamSniper.Meshes.SM_BeamSniper_HeatSinkA", , "img:///UILibrary_Common.UI_BeamSniper.BeamSniper_HeatsinkA");
	//Template.AddDefaultAttachment('Light', "BeamAttachments.Meshes.BeamFlashLight");

	Template.iPhysicsImpulse = 5;

	// Template.SetUIStatMarkup(class'XLocalizedData'.default.PierceLabel, eStat_ArmorPiercing, default.SCOUTRIFLE_BEAM_BASEDAMAGE.PIERCE);

	Template.CanBeBuilt = false;
	Template.StartingItem = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 30;

	Template.RewardDecks.AddItem('T3AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}