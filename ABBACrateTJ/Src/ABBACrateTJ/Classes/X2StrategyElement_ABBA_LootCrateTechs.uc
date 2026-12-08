class X2StrategyElement_ABBA_LootCrateTechs extends X2StrategyElement config (LootCrates);

var config int T1LOOTCRATE_UNLOCK_TIME_DAYS;
var config int T1LOOTCRATE_ENGINEERING_SCORE;
var config int T1LOOTCRATE_SCIENTIST_SCORE;
var config int T1LOOTCRATE_SUPPLIES_COST;
var config int T1LOOTCRATE_ALLOY_COST;
var config int T1LOOTCRATE_ELERIUM_COST;
var config int T1LOOTCRATE_CORE_COST;


var config int T2LOOTCRATE_UNLOCK_TIME_DAYS;
var config int T2LOOTCRATE_ENGINEERING_SCORE;
var config int T2LOOTCRATE_SCIENTIST_SCORE;
var config int T2LOOTCRATE_SUPPLIES_COST;
var config int T2LOOTCRATE_ALLOY_COST;
var config int T2LOOTCRATE_ELERIUM_COST;
var config int T2LOOTCRATE_CORE_COST;


var config int T3LOOTCRATE_UNLOCK_TIME_DAYS;
var config int T3LOOTCRATE_ENGINEERING_SCORE;
var config int T3LOOTCRATE_SCIENTIST_SCORE;
var config int T3LOOTCRATE_SUPPLIES_COST;
var config int T3LOOTCRATE_ALLOY_COST;
var config int T3LOOTCRATE_ELERIUM_COST;
var config int T3LOOTCRATE_CORE_COST;

var config int T1LOOTCRATEFREE_UNLOCK_TIME_DAYS;
var config int T1LOOTCRATEFREE_ENGINEERING_SCORE;
var config int T1LOOTCRATEFREE_SCIENTIST_SCORE;


var config int T2LOOTCRATEFREE_UNLOCK_TIME_DAYS;
var config int T2LOOTCRATEFREE_ENGINEERING_SCORE;
var config int T2LOOTCRATEFREE_SCIENTIST_SCORE;


var config int T3LOOTCRATEFREE_UNLOCK_TIME_DAYS;
var config int T3LOOTCRATEFREE_ENGINEERING_SCORE;
var config int T3LOOTCRATEFREE_SCIENTIST_SCORE;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Techs;

	Techs.AddItem(UnlockT1AdventLootCrate());
	Techs.AddItem(UnlockT2AdventLootCrate());
	Techs.AddItem(UnlockT3AdventLootCrate());

	Techs.AddItem(UnlockT1AdventLootCrateFree());
	Techs.AddItem(UnlockT2AdventLootCrateFree());
	Techs.AddItem(UnlockT3AdventLootCrateFree());

	return Techs;
}

static function X2DataTemplate UnlockT1AdventLootCrate()
{
	local X2TechTemplate Template;
	local ArtifactCost					Resources;

	`CREATE_X2TEMPLATE(class'X2TechTemplate', Template, 'UnlockT1AdventLootCrate');

	Template.PointsToComplete = class'X2StrategyElement_DefaultTechs'.static.StafferXDays(1, default.T1LOOTCRATE_UNLOCK_TIME_DAYS);
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-WeaponLoot";
	Template.SortingTier = 2;
	
	// Created Item
	Template.ResearchCompletedFn = class'X2StrategyElement_DefaultTechs'.static.GiveDeckedItemReward;
	Template.RewardDeck = 'T1AdventWeaponLoot';

	//	Requirements
	if (default.T1LOOTCRATE_ENGINEERING_SCORE > 0) Template.Requirements.RequiredEngineeringScore = default.T1LOOTCRATE_ENGINEERING_SCORE;
	if (default.T1LOOTCRATE_SCIENTIST_SCORE > 0) Template.Requirements.RequiredScienceScore = default.T1LOOTCRATE_SCIENTIST_SCORE;

	Template.Requirements.bVisibleIfPersonnelGatesNotMet = true;
	Template.Requirements.bVisibleIfItemsNotMet=false;

	// Cost

	Resources.ItemTemplateName = 'T1AdventWeaponLootCrate';
	Resources.Quantity = 1;
	Template.Cost.ResourceCosts.AddItem(Resources);

	if (default.T1LOOTCRATE_SUPPLIES_COST > 0)
	{
		Resources.ItemTemplateName = 'Supplies';
		Resources.Quantity = default.T1LOOTCRATE_SUPPLIES_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T1LOOTCRATE_ALLOY_COST > 0)
	{
		Resources.ItemTemplateName = 'AlienAlloy';
		Resources.Quantity = default.T1LOOTCRATE_ALLOY_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T1LOOTCRATE_ELERIUM_COST > 0)
	{
		Resources.ItemTemplateName = 'EleriumDust';
		Resources.Quantity = default.T1LOOTCRATE_ELERIUM_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T1LOOTCRATE_CORE_COST > 0)
	{
		Resources.ItemTemplateName = 'EleriumCore';
		Resources.Quantity = default.T1LOOTCRATE_CORE_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	Template.bProvingGround = true;
	Template.bRepeatable = true;

	return Template;
}

static function X2DataTemplate UnlockT2AdventLootCrate()
{
	local X2TechTemplate Template;
	local ArtifactCost					Resources;

	`CREATE_X2TEMPLATE(class'X2TechTemplate', Template, 'UnlockT2AdventLootCrate');

	Template.PointsToComplete = class'X2StrategyElement_DefaultTechs'.static.StafferXDays(1, default.T2LOOTCRATE_UNLOCK_TIME_DAYS);
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-HeavyLoot";
	Template.SortingTier = 2;
	
	// Created Item
	Template.ResearchCompletedFn = class'X2StrategyElement_DefaultTechs'.static.GiveDeckedItemReward;
	Template.RewardDeck = 'T2AdventWeaponLoot';

	//	Requirements
	if (default.T2LOOTCRATE_ENGINEERING_SCORE > 0) Template.Requirements.RequiredEngineeringScore = default.T2LOOTCRATE_ENGINEERING_SCORE;
	if (default.T2LOOTCRATE_SCIENTIST_SCORE > 0) Template.Requirements.RequiredScienceScore = default.T2LOOTCRATE_SCIENTIST_SCORE;

	Template.Requirements.bVisibleIfPersonnelGatesNotMet = true;
	Template.Requirements.bVisibleIfItemsNotMet=false;

	// Cost

	Resources.ItemTemplateName = 'T2AdventWeaponLootCrate';
	Resources.Quantity = 1;
	Template.Cost.ResourceCosts.AddItem(Resources);

	if (default.T2LOOTCRATE_SUPPLIES_COST > 0)
	{
		Resources.ItemTemplateName = 'Supplies';
		Resources.Quantity = default.T2LOOTCRATE_SUPPLIES_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T2LOOTCRATE_ALLOY_COST > 0)
	{
		Resources.ItemTemplateName = 'AlienAlloy';
		Resources.Quantity = default.T2LOOTCRATE_ALLOY_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T2LOOTCRATE_ELERIUM_COST > 0)
	{
		Resources.ItemTemplateName = 'EleriumDust';
		Resources.Quantity = default.T2LOOTCRATE_ELERIUM_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T2LOOTCRATE_CORE_COST > 0)
	{
		Resources.ItemTemplateName = 'EleriumCore';
		Resources.Quantity = default.T2LOOTCRATE_CORE_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	Template.bProvingGround = true;
	Template.bRepeatable = true;

	return Template;
}

static function X2DataTemplate UnlockT3AdventLootCrate()
{
	local X2TechTemplate Template;
	local ArtifactCost					Resources;

	`CREATE_X2TEMPLATE(class'X2TechTemplate', Template, 'UnlockT3AdventLootCrate');

	Template.PointsToComplete = class'X2StrategyElement_DefaultTechs'.static.StafferXDays(1, default.T3LOOTCRATE_UNLOCK_TIME_DAYS);
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-TechLoot";
	Template.SortingTier = 2;
	
	// Created Item
	Template.ResearchCompletedFn = class'X2StrategyElement_DefaultTechs'.static.GiveDeckedItemReward;
	Template.RewardDeck = 'T3AdventWeaponLoot';

	//	Requirements
	if (default.T3LOOTCRATE_ENGINEERING_SCORE > 0) Template.Requirements.RequiredEngineeringScore = default.T3LOOTCRATE_ENGINEERING_SCORE;
	if (default.T3LOOTCRATE_SCIENTIST_SCORE > 0) Template.Requirements.RequiredScienceScore = default.T3LOOTCRATE_SCIENTIST_SCORE;

	Template.Requirements.bVisibleIfPersonnelGatesNotMet = true;
	Template.Requirements.bVisibleIfItemsNotMet=false;

	// Cost

	Resources.ItemTemplateName = 'T3AdventWeaponLootCrate';
	Resources.Quantity = 1;
	Template.Cost.ResourceCosts.AddItem(Resources);

	if (default.T3LOOTCRATE_SUPPLIES_COST > 0)
	{
		Resources.ItemTemplateName = 'Supplies';
		Resources.Quantity = default.T3LOOTCRATE_SUPPLIES_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T3LOOTCRATE_ALLOY_COST > 0)
	{
		Resources.ItemTemplateName = 'AlienAlloy';
		Resources.Quantity = default.T3LOOTCRATE_ALLOY_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T3LOOTCRATE_ELERIUM_COST > 0)
	{
		Resources.ItemTemplateName = 'EleriumDust';
		Resources.Quantity = default.T3LOOTCRATE_ELERIUM_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	if (default.T3LOOTCRATE_CORE_COST > 0)
	{
		Resources.ItemTemplateName = 'EleriumCore';
		Resources.Quantity = default.T3LOOTCRATE_CORE_COST;
		Template.Cost.ResourceCosts.AddItem(Resources);
	}

	Template.bProvingGround = true;
	Template.bRepeatable = true;

	return Template;
}

static function X2DataTemplate UnlockT1AdventLootCrateFree()
{
	local X2TechTemplate Template;
	local ArtifactCost					Resources;

	`CREATE_X2TEMPLATE(class'X2TechTemplate', Template, 'UnlockT1AdventLootCrateFree');

	Template.PointsToComplete = class'X2StrategyElement_DefaultTechs'.static.StafferXDays(1, default.T1LootCrateFree_UNLOCK_TIME_DAYS);
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-WeaponLoot";
	Template.SortingTier = 3;
	
	// Created Item
	Template.ResearchCompletedFn = class'X2StrategyElement_DefaultTechs'.static.GiveDeckedItemReward;
	Template.RewardDeck = 'T1AdventWeaponLoot';

	//	Requirements
	if (default.T1LootCrateFree_ENGINEERING_SCORE > 0) Template.Requirements.RequiredEngineeringScore = default.T1LootCrateFree_ENGINEERING_SCORE;
	if (default.T1LootCrateFree_SCIENTIST_SCORE > 0) Template.Requirements.RequiredScienceScore = default.T1LootCrateFree_SCIENTIST_SCORE;

	Template.Requirements.bVisibleIfPersonnelGatesNotMet = true;
	Template.Requirements.bVisibleIfItemsNotMet=false;

	// Cost

	Resources.ItemTemplateName = 'T1AdventWeaponLootCrate';
	Resources.Quantity = 1;
	Template.Cost.ResourceCosts.AddItem(Resources);

	Template.bProvingGround = true;
	Template.bRepeatable = true;

	return Template;
}

static function X2DataTemplate UnlockT2AdventLootCrateFree()
{
	local X2TechTemplate Template;
	local ArtifactCost					Resources;

	`CREATE_X2TEMPLATE(class'X2TechTemplate', Template, 'UnlockT2AdventLootCrateFree');

	Template.PointsToComplete = class'X2StrategyElement_DefaultTechs'.static.StafferXDays(1, default.T2LootCrateFree_UNLOCK_TIME_DAYS);
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-HeavyLoot";
	Template.SortingTier = 3;
	
	// Created Item
	Template.ResearchCompletedFn = class'X2StrategyElement_DefaultTechs'.static.GiveDeckedItemReward;
	Template.RewardDeck = 'T2AdventWeaponLoot';

	//	Requirements
	if (default.T2LootCrateFree_ENGINEERING_SCORE > 0) Template.Requirements.RequiredEngineeringScore = default.T2LootCrateFree_ENGINEERING_SCORE;
	if (default.T2LootCrateFree_SCIENTIST_SCORE > 0) Template.Requirements.RequiredScienceScore = default.T2LootCrateFree_SCIENTIST_SCORE;

	Template.Requirements.bVisibleIfPersonnelGatesNotMet = true;
	Template.Requirements.bVisibleIfItemsNotMet=false;

	// Cost

	Resources.ItemTemplateName = 'T2AdventWeaponLootCrate';
	Resources.Quantity = 1;
	Template.Cost.ResourceCosts.AddItem(Resources);

	Template.bProvingGround = true;
	Template.bRepeatable = true;

	return Template;
}

static function X2DataTemplate UnlockT3AdventLootCrateFree()
{
	local X2TechTemplate Template;
	local ArtifactCost					Resources;

	`CREATE_X2TEMPLATE(class'X2TechTemplate', Template, 'UnlockT3AdventLootCrateFree');

	Template.PointsToComplete = class'X2StrategyElement_DefaultTechs'.static.StafferXDays(1, default.T3LootCrateFree_UNLOCK_TIME_DAYS);
	Template.strImage = "img:///NelVlesis_Overrides.Items.ABB-TechLoot";
	Template.SortingTier = 3;
	
	// Created Item
	Template.ResearchCompletedFn = class'X2StrategyElement_DefaultTechs'.static.GiveDeckedItemReward;
	Template.RewardDeck = 'T3AdventWeaponLoot';

	//	Requirements
	if (default.T3LootCrateFree_ENGINEERING_SCORE > 0) Template.Requirements.RequiredEngineeringScore = default.T3LootCrateFree_ENGINEERING_SCORE;
	if (default.T3LootCrateFree_SCIENTIST_SCORE > 0) Template.Requirements.RequiredScienceScore = default.T3LootCrateFree_SCIENTIST_SCORE;

	Template.Requirements.bVisibleIfPersonnelGatesNotMet = true;
	Template.Requirements.bVisibleIfItemsNotMet=false;

	// Cost

	Resources.ItemTemplateName = 'T3AdventWeaponLootCrate';
	Resources.Quantity = 1;
	Template.Cost.ResourceCosts.AddItem(Resources);

	Template.bProvingGround = true;
	Template.bRepeatable = true;

	return Template;
}
