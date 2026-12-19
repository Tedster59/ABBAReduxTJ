class X2Item_ABBA_LMG extends X2Item_DefaultWeapons config(ABBA_LMG_Options);

var config WeaponDamageValue ABBA_LMG_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_LMG_LASER_BASEDAMAGE;
var config WeaponDamageValue ABBA_LMG_PLASMA_BASEDAMAGE;
var config WeaponDamageValue ABBA_LMG_LASERM2_BASEDAMAGE;
var config WeaponDamageValue ABBA_LMG_PLASMAM2_BASEDAMAGE;

var config array<int> ABBA_LMG_RANGE;
var config array<int> ABBA_HMG_RANGE;

var config int ABBA_LMG_CONVENTIONAL_AIM;
var config int ABBA_LMG_CONVENTIONAL_CRITCHANCE;
var config int ABBA_LMG_CONVENTIONAL_ICLIPSIZE;
var config int ABBA_LMG_CONVENTIONAL_ISOUNDRANGE;
var config int ABBA_LMG_CONVENTIONAL_IENVIRONMENTDAMAGE;
var config int ABBA_LMG_CONVENTIONAL_UPGRADESLOTS;

var config int ABBA_LMG_LASER_AIM;
var config int ABBA_LMG_LASER_CRITCHANCE;
var config int ABBA_LMG_LASER_ICLIPSIZE;
var config int ABBA_LMG_LASER_ISOUNDRANGE;
var config int ABBA_LMG_LASER_IENVIRONMENTDAMAGE;
var config int ABBA_LMG_LASER_UPGRADESLOTS;

var config int ABBA_LMG_LASER_BLACKMARKET_VALUE;
var config array<name> ABBA_LMG_LASER_REQUIRED_TECHS;
var config array<name> ABBA_LMG_LASER_BUILD_COST_TYPE;
var config array<int> ABBA_LMG_LASER_BUILD_COST_QUANTITY;

var config int ABBA_LMG_PLASMA_AIM;
var config int ABBA_LMG_PLASMA_CRITCHANCE;
var config int ABBA_LMG_PLASMA_ICLIPSIZE;
var config int ABBA_LMG_PLASMA_ISOUNDRANGE;
var config int ABBA_LMG_PLASMA_IENVIRONMENTDAMAGE;
var config int ABBA_LMG_PLASMA_UPGRADESLOTS;

var config int ABBA_LMG_PLASMA_BLACKMARKET_VALUE;
var config array<name> ABBA_LMG_PLASMA_REQUIRED_TECHS;
var config array<name> ABBA_LMG_PLASMA_BUILD_COST_TYPE;
var config array<int> ABBA_LMG_PLASMA_BUILD_COST_QUANTITY;

var config int ABBA_LMG_LASERM2_AIM;
var config int ABBA_LMG_LASERM2_CRITCHANCE;
var config int ABBA_LMG_LASERM2_ICLIPSIZE;
var config int ABBA_LMG_LASERM2_ISOUNDRANGE;
var config int ABBA_LMG_LASERM2_IENVIRONMENTDAMAGE;
var config int ABBA_LMG_LASERM2_UPGRADESLOTS;

var config int ABBA_LMG_LASERM2_BLACKMARKET_VALUE;
var config array<name> ABBA_LMG_LASERM2_REQUIRED_TECHS;
var config array<name> ABBA_LMG_LASERM2_BUILD_COST_TYPE;
var config array<int> ABBA_LMG_LASERM2_BUILD_COST_QUANTITY;

var config int ABBA_LMG_PLASMAM2_AIM;
var config int ABBA_LMG_PLASMAM2_CRITCHANCE;
var config int ABBA_LMG_PLASMAM2_ICLIPSIZE;
var config int ABBA_LMG_PLASMAM2_ISOUNDRANGE;
var config int ABBA_LMG_PLASMAM2_IENVIRONMENTDAMAGE;
var config int ABBA_LMG_PLASMAM2_UPGRADESLOTS;

var config int ABBA_LMG_PLASMAM2_BLACKMARKET_VALUE;
var config array<name> ABBA_LMG_PLASMAM2_REQUIRED_TECHS;
var config array<name> ABBA_LMG_PLASMAM2_BUILD_COST_TYPE;
var config array<int> ABBA_LMG_PLASMAM2_BUILD_COST_QUANTITY;


static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_LMG_CV());
	Weapons.AddItem(CreateTemplate_ABBA_LMG_LASER());
	Weapons.AddItem(CreateTemplate_ABBA_LMG_PLASMA());
	Weapons.AddItem(CreateTemplate_ABBA_LMG_LASERM2());
	Weapons.AddItem(CreateTemplate_ABBA_LMG_PLASMAM2());

	return Weapons;
}

static function X2DataTemplate CreateTemplate_ABBA_LMG_CV()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_LMG_CV');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = 'conventional';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Cannon_Base";
	Template.EquipSound = "Conventional_Weapon_Equip";
	Template.Tier = 0;

	Template.RangeAccuracy = default.ABBA_LMG_RANGE;
	Template.BaseDamage = default.ABBA_LMG_CONVENTIONAL_BASEDAMAGE;
	Template.Aim = default.ABBA_LMG_CONVENTIONAL_AIM;
	Template.CritChance = default.ABBA_LMG_CONVENTIONAL_CRITCHANCE;
	Template.iClipSize = default.ABBA_LMG_CONVENTIONAL_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_LMG_CONVENTIONAL_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_LMG_CONVENTIONAL_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_LMG_CONVENTIONAL_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBSpray');
	Template.Abilities.AddItem('SniperRifleOverwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon');

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE1Cannon.WP_TLE1Cannon"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = true;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = true;
	Template.TradingPostValue = 0;

	Template.DamageTypeTemplateName = 'Projectile_Conventional';

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_LMG_LASER()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_LMG_LASER');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = 'magnetic';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Cannon_Laser_Base";
	Template.EquipSound = "Magnetic_Weapon_Equip";
	Template.Tier = 3;

	Template.RangeAccuracy = default.ABBA_LMG_RANGE;
	Template.BaseDamage = default.ABBA_LMG_LASER_BASEDAMAGE;
	Template.Aim = default.ABBA_LMG_LASER_AIM;
	Template.CritChance = default.ABBA_LMG_LASER_CRITCHANCE;
	Template.iClipSize = default.ABBA_LMG_LASER_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_LMG_LASER_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_LMG_LASER_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_LMG_LASER_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBSpray');
	Template.Abilities.AddItem('SniperRifleOverwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_LMG_LASER_CRITCHANCE);

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE2Cannon.WP_TLE2Cannon"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_LMG_LASER_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_LMG_LASER_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_LMG_LASER_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_LMG_LASER_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_LMG_LASER_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_LMG_LASER_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 20;

	return Template;
}


static function X2DataTemplate CreateTemplate_ABBA_LMG_PLASMA()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_LMG_PLASMA');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = 'magnetic';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Cannon_Plasma_Base";
	Template.EquipSound = "Magnetic_Weapon_Equip";
	Template.Tier = 3;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_HMG_RANGE;
	Template.BaseDamage = default.ABBA_LMG_PLASMA_BASEDAMAGE;
	Template.Aim = default.ABBA_LMG_PLASMA_AIM;
	Template.CritChance = default.ABBA_LMG_PLASMA_CRITCHANCE;
	Template.iClipSize = default.ABBA_LMG_PLASMA_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_LMG_PLASMA_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_LMG_PLASMA_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_LMG_PLASMA_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('SniperRifleOverwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon');
	Template.Abilities.AddItem('Squadsight');

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE3Cannon.WP_TLE3Cannon"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_LMG_PLASMA_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_LMG_PLASMA_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_LMG_PLASMA_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_LMG_PLASMA_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_LMG_PLASMA_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_LMG_PLASMA_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 20;

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_LMG_LASERM2()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_LMG_LASERM2');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = 'beam';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Cannon_Laser_Base";
	Template.EquipSound = "Beam_Weapon_Equip";
	Template.Tier = 0;

	Template.RangeAccuracy = default.ABBA_LMG_RANGE;
	Template.BaseDamage = default.ABBA_LMG_LASERM2_BASEDAMAGE;
	Template.Aim = default.ABBA_LMG_LASERM2_AIM;
	Template.CritChance = default.ABBA_LMG_LASERM2_CRITCHANCE;
	Template.iClipSize = default.ABBA_LMG_LASERM2_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_LMG_LASERM2_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_LMG_LASERM2_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_LMG_LASERM2_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('ABBSpray');
	Template.Abilities.AddItem('SniperRifleOverwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon');

	Template.SetUIStatMarkup(class'XLocalizedData'.default.CriticalChanceBonusLabel, eStat_CritChance, default.ABBA_LMG_LASERM2_CRITCHANCE);

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE2Cannon.WP_TLE2Cannon"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_LMG_LASERM2_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_LMG_LASERM2_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_LMG_LASERM2_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_LMG_LASERM2_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_LMG_LASERM2_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_LMG_LASERM2_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 40;

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_LMG_PLASMAM2()
{
	local X2WeaponTemplate Template;
	local ArtifactCost	Resources;
	local int i;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_LMG_PLASMAM2');
	Template.WeaponPanelImage = "_ConventionalCannon";

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'cannon';
	Template.WeaponTech = 'beam';
	Template.strImage = "img:///UILibrary_TLE_Common.TLE_Cannon_Plasma_Base";
	Template.EquipSound = "Beam_Weapon_Equip";
	Template.Tier = 3;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeponLoot.WeaponCase"));

	Template.RangeAccuracy = default.ABBA_HMG_RANGE;
	Template.BaseDamage = default.ABBA_LMG_PLASMAM2_BASEDAMAGE;
	Template.Aim = default.ABBA_LMG_PLASMAM2_AIM;
	Template.CritChance = default.ABBA_LMG_PLASMAM2_CRITCHANCE;
	Template.iClipSize = default.ABBA_LMG_PLASMAM2_ICLIPSIZE;
	Template.iSoundRange = default.ABBA_LMG_PLASMAM2_ISOUNDRANGE;
	Template.iEnvironmentDamage = default.ABBA_LMG_PLASMAM2_IENVIRONMENTDAMAGE;
	Template.iTypicalActionCost = 2;
	Template.NumUpgradeSlots = default.ABBA_LMG_PLASMAM2_UPGRADESLOTS;
	Template.bIsLargeWeapon = true;

	Template.InventorySlot = eInvSlot_PrimaryWeapon;
	
	Template.Abilities.AddItem('SniperStandardFire');
	Template.Abilities.AddItem('SniperRifleOverwatch');
	Template.Abilities.AddItem('OverwatchShot');
	Template.Abilities.AddItem('HotLoadAmmo');
	Template.Abilities.AddItem('FullReloadCannon');
	Template.Abilities.AddItem('Squadsight');

	// This all the resources; sounds, animations, models, physics, the works.
	Template.GameArchetype = "TLE3Cannon.WP_TLE3Cannon"; 
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_Cannon';
	
	Template.iPhysicsImpulse = 5;

	Template.StartingItem = false;
	Template.CanBeBuilt = true;
	Template.bInfiniteItem = false;
	Template.TradingPostValue = default.ABBA_LMG_PLASMAM2_BLACKMARKET_VALUE;
	Template.Requirements.RequiredTechs = default.ABBA_LMG_PLASMAM2_REQUIRED_TECHS;

			for (i = 0; i < default.ABBA_LMG_PLASMAM2_BUILD_COST_TYPE.Length; i++)
			{
				if (default.ABBA_LMG_PLASMAM2_BUILD_COST_QUANTITY[i] > 0)
				{
	Resources.ItemTemplateName = default.ABBA_LMG_PLASMAM2_BUILD_COST_TYPE[i];
	Resources.Quantity = default.ABBA_LMG_PLASMAM2_BUILD_COST_QUANTITY[i];
	Template.Cost.ResourceCosts.AddItem(Resources);
				}
			}

	Template.DamageTypeTemplateName = 'Projectile_BeamXCom';

	Template.Requirements.RequiredEngineeringScore = 40;

	return Template;
}