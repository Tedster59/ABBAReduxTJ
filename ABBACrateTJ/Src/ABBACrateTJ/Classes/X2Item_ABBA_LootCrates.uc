class X2Item_ABBA_LootCrates extends X2Item;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	Templates.AddItem(T1AdventWeaponLootCrate());
	Templates.AddItem(T2AdventWeaponLootCrate());
	Templates.AddItem(T3AdventWeaponLootCrate());

	return Templates;
}

static function X2DataTemplate T1AdventWeaponLootCrate()
{
	local X2ItemTemplate Template;

	`CREATE_X2TEMPLATE(class'X2ItemTemplate', Template, 'T1AdventWeaponLootCrate');

	Template.ItemCat = 'resource';
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-WeaponLoot";

	Template.HideInInventory = false;
	Template.HideInLootRecovered = false;

	Template.TradingPostValue = 5;

	return Template;
}

static function X2DataTemplate T2AdventWeaponLootCrate()
{
	local X2ItemTemplate Template;

	`CREATE_X2TEMPLATE(class'X2ItemTemplate', Template, 'T2AdventWeaponLootCrate');

	Template.ItemCat = 'resource';
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-HeavyLoot";

	Template.HideInInventory = false;
	Template.HideInLootRecovered = false;

	Template.TradingPostValue = 10;

	return Template;
}

static function X2DataTemplate T3AdventWeaponLootCrate()
{
	local X2ItemTemplate Template;

	`CREATE_X2TEMPLATE(class'X2ItemTemplate', Template, 'T3AdventWeaponLootCrate');

	Template.ItemCat = 'resource';
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-TechLoot";

	Template.HideInInventory = false;
	Template.HideInLootRecovered = false;

	Template.TradingPostValue = 15;

	return Template;
}
