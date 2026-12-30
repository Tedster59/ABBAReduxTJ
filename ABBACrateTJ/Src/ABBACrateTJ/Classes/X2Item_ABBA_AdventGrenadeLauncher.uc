class X2Item_ABBA_AdventGrenadeLauncher extends X2Item_DefaultWeapons config(ABBA_AdventGrenadeLauncher_Options);

var config WeaponDamageValue ABBA_ADVENT_GRENADELAUNCHER_CONVENTIONAL_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_GRENADELAUNCHER_MAGNETIC_BASEDAMAGE;
var config WeaponDamageValue ABBA_ADVENT_GRENADELAUNCHER_BEAM_BASEDAMAGE;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Weapons;

	Weapons.AddItem(CreateTemplate_ABBA_Advent_GrenadeLauncher_CV());
	Weapons.AddItem(CreateTemplate_ABBA_Advent_GrenadeLauncher_MG());
	Weapons.AddItem(CreateTemplate_ABBA_Advent_GrenadeLauncher_BM());

	return Weapons;
}

static function X2DataTemplate CreateTemplate_ABBA_Advent_GrenadeLauncher_CV()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_Advent_GrenadeLauncher_CV');

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'ABBAacidbloblauncher';
	Template.WeaponTech = 'laser_lw';
	Template.strImage = "img:///NewAdventWeapons.UI_AdvGrenadeLauncher";
	Template.EquipSound = "Secondary_Weapon_Equip_Conventional";

	Template.iSoundRange = 50;
	Template.bSoundOriginatesFromOwnerLocation = false;
	Template.TradingPostValue = 10;
	Template.iRange = 10;
	Template.iRadius = 2;
	Template.iClipSize = 2;
	Template.Tier = 2;
	Template.NumUpgradeSlots = 0;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));
	Template.BaseDamage = default.ABBA_ADVENT_GRENADELAUNCHER_CONVENTIONAL_BASEDAMAGE;

	Template.GameArchetype = "NewAdventWeapons.WP_GrenadeLauncher_MG_Advent";

	Template.InventorySlot = eInvSlot_SecondaryWeapon;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.Abilities.AddItem('ABBAcidBlobCV');

	Template.TradingPostValue = 10;
	Template.RewardDecks.AddItem('T1AdventWeaponLoot');
		
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_Advent_GrenadeLauncher_MG()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_Advent_GrenadeLauncher_MG');

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'ABBAacidbloblauncher';
	Template.WeaponTech = 'coilgun_lw';
	Template.strImage = "img:///NewAdventWeapons.UI_AdvGrenadeLauncher";
	Template.EquipSound = "Secondary_Weapon_Equip_Magnetic";

	Template.iSoundRange = 50;
	Template.bSoundOriginatesFromOwnerLocation = false;
	Template.TradingPostValue = 20;
	Template.iRange = 12;
	Template.iRadius = 3;
	Template.iClipSize = 3;
	Template.Tier = 4;
	Template.NumUpgradeSlots = 0;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));
	Template.BaseDamage = default.ABBA_ADVENT_GRENADELAUNCHER_MAGNETIC_BASEDAMAGE;

	Template.GameArchetype = "NewAdventWeapons.WP_GrenadeLauncher_MG_Advent";

	Template.InventorySlot = eInvSlot_SecondaryWeapon;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.Abilities.AddItem('ABBAcidBlobMG');

	Template.TradingPostValue = 20;
	Template.RewardDecks.AddItem('T2AdventWeaponLoot');
		
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';

	return Template;
}

static function X2DataTemplate CreateTemplate_ABBA_Advent_GrenadeLauncher_BM()
{
	local X2WeaponTemplate Template;

	`CREATE_X2TEMPLATE(class'X2WeaponTemplate', Template, 'ABBA_Advent_GrenadeLauncher_BM');

	Template.ItemCat = 'weapon';
	Template.WeaponCat = 'ABBAacidbloblauncher';
	Template.WeaponTech = 'beam';
	Template.strImage = "img:///NewAdventWeapons.UI_AdvGrenadeLauncher";
	Template.EquipSound = "Secondary_Weapon_Equip_Beam";

	Template.iSoundRange = 50;
	Template.bSoundOriginatesFromOwnerLocation = false;
	Template.TradingPostValue = 30;
	Template.iRange = 14;
	Template.iRadius = 4;
	Template.iClipSize = 4;
	Template.Tier = 5;
	Template.NumUpgradeSlots = 0;
	Template.LootStaticMesh = StaticMesh(`CONTENT.RequestGameArchetype("ABB_WeaponLoot.WeaponCase"));
	Template.BaseDamage = default.ABBA_ADVENT_GRENADELAUNCHER_BEAM_BASEDAMAGE;

	Template.GameArchetype = "NewAdventWeapons.WP_GrenadeLauncher_MG_Advent";

	Template.InventorySlot = eInvSlot_SecondaryWeapon;

	Template.StartingItem = false;
	Template.CanBeBuilt = false;
	Template.bInfiniteItem = false;
	Template.Abilities.AddItem('ABBAcidBlobBM');

	Template.TradingPostValue = 30;
	Template.RewardDecks.AddItem('T3AdventWeaponLoot');
		
	Template.UIArmoryCameraPointTag = 'UIPawnLocation_WeaponUpgrade_AssaultRifle';

	return Template;
}