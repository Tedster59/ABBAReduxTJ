class X2Item_ABBA_AdventCannon extends X2Item_DefaultWeapons config(ABBA_AdventCannon_Options);

var config WeaponDamageValue ABBA_ADVENT_CANNON_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_CANNON_MAGNETIC_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_CANNON_BEAM_BASEDAMAGE;

var config array<int> ABBA_ADVENT_CANNON_RANGE;

var config int ABBA_ADVENT_CANNON_CONVENTIONAL_AIM;
var config int ABBA_ADVENT_CANNON_CONVENTIONAL_CRITCHANCE;
var config int ABBA_ADVENT_CANNON_CONVENTIONAL_ICLIPSIZE;
var config int ABBA_ADVENT_CANNON_CONVENTIONAL_ISOUNDRANGE;
var config int ABBA_ADVENT_CANNON_CONVENTIONAL_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_CANNON_CONVENTIONAL_UPGRADESLOTS;
var config name ABBA_ADVENT_CANNON_CONVENTIONAL_TECHTIER;

var config int ABBA_ADVENT_CANNON_MAGNETIC_AIM;
var config int ABBA_ADVENT_CANNON_MAGNETIC_CRITCHANCE;
var config int ABBA_ADVENT_CANNON_MAGNETIC_ICLIPSIZE;
var config int ABBA_ADVENT_CANNON_MAGNETIC_ISOUNDRANGE;
var config int ABBA_ADVENT_CANNON_MAGNETIC_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_CANNON_MAGNETIC_UPGRADESLOTS;
var config name ABBA_ADVENT_CANNON_MAGNETIC_TECHTIER;

var config int ABBA_ADVENT_CANNON_BEAM_AIM;
var config int ABBA_ADVENT_CANNON_BEAM_CRITCHANCE;
var config int ABBA_ADVENT_CANNON_BEAM_ICLIPSIZE;
var config int ABBA_ADVENT_CANNON_BEAM_ISOUNDRANGE;
var config int ABBA_ADVENT_CANNON_BEAM_IENVIRONMENTDAMAGE;
var config int ABBA_ADVENT_CANNON_BEAM_UPGRADESLOTS;
var config name ABBA_ADVENT_CANNON_BEAM_TECHTIER;


static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_Cannon_CV());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_Cannon_MG());
	Weapons.AddItem(CreateTemplate_ABBA_ADVENT_Cannon_BM());

	return Weapons;
}

static function X2DataTemplate CreateTemplate_ABBA_ADVENT_Cannon_CV()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_Cannon_CV');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = default.ABBA_ADVENT_CANNON_CONVENTIONAL_TECHTIER;
	Template.strImage = "img:///UILibrary_Common.AlienWeapons.AdventMecGun";
	Template.EquipSound = "Conventional_Weapon_Equip";
	Template.Tier = 2;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_CANNON_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_CANNON_CONVENTIONAL_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_CANNON_CONVENTIONAL_AIM;
	Template.CritChance = default.ABBA_ADVENT_CANNON_CONVENTIONAL_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_CANNON_CONVENTIONAL_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_CANNON_CONVENTIONAL_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_CANNON_CONVENTIONAL_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_ADVENT_CANNON_CONVENTIONAL_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBReadyForAnything');
	Template.Abilities.AddItem('ABBCannonCloseCombatSpecialist');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon_Crate');

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_Cannon_MG_Advent"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 10;

	Template.RewardDecks.AddItem('T1AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}


static function X2DataTemplate CreateTemplate_ABBA_ADVENT_Cannon_MG()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_Cannon_MG');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = default.ABBA_ADVENT_CANNON_MAGNETIC_TECHTIER;
	Template.strImage = "img:///UILibrary_Common.AlienWeapons.AdventMecGun";
	Template.EquipSound = "Conventional_Weapon_Equip";
	Template.Tier = 4;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_CANNON_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_CANNON_MAGNETIC_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_CANNON_MAGNETIC_AIM;
	Template.CritChance = default.ABBA_ADVENT_CANNON_MAGNETIC_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_CANNON_MAGNETIC_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_CANNON_MAGNETIC_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_CANNON_MAGNETIC_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_ADVENT_CANNON_MAGNETIC_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBReadyForAnything');
	Template.Abilities.AddItem('ABBCannonCloseCombatSpecialist');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon_Crate');

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_Cannon_MG_Advent"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 20;

	Template.RewardDecks.AddItem('T2AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}


static function X2DataTemplate CreateTemplate_ABBA_ADVENT_Cannon_BM()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_ADVENT_Cannon_BM');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = default.ABBA_ADVENT_CANNON_BEAM_TECHTIER;
	Template.strImage = "img:///UILibrary_Common.AlienWeapons.AdventMecGun";
	Template.EquipSound = "Conventional_Weapon_Equip";
	Template.Tier = 5;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_ADVENT_CANNON_RANGE;
	Template.BaseDamage = default.ABBA_ADVENT_CANNON_BEAM_BASEDAMAGE;
	Template.Aim = default.ABBA_ADVENT_CANNON_BEAM_AIM;
	Template.CritChance = default.ABBA_ADVENT_CANNON_BEAM_CRITCHANCE;
	Template.iClipSize = default.ABBA_ADVENT_CANNON_BEAM_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_ADVENT_CANNON_BEAM_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_ADVENT_CANNON_BEAM_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_ADVENT_CANNON_BEAM_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBReadyForAnything');
	Template.Abilities.AddItem('ABBCannonCloseCombatSpecialist');
	Template.Abilities.AddItem('Overwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon_Crate');

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "NewAdventWeapons.WP_Cannon_MG_Advent"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = 30;

	Template.RewardDecks.AddItem('T3AdventWeaponLoot');

	Template.DamageTypeTemplateName = 'Projectile_MagXCom';

	return Template;
}