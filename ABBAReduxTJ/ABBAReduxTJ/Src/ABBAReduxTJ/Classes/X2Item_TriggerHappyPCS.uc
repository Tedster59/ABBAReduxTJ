class X2Item_TriggerHappyPCS extends X2Item_DefaultResources;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Resources;

	Resources.AddItem(CreateABBTriggerHappyPCS());

	Return Resources;
}

static function X2DataTemplate CreateABBTriggerHappyPCS()
{
	local X2EquipmentTemplate Template;

	`CREATE_X2TEMPLATE(class'X2EquipmentTemplate', Template, 'ABBTriggerHappyPCS');
    Template.LootStaticMesh = StaticMesh'UI_3D.Loot.AdventPCS';
    Template.strImage = "img:///ABBAIcons.ABBA_Inv_CombatSim_TriggerHappy";
    //Template.strInventoryImage = "img:///UILibrary_LW_PerkPack.LW_AbilityDepthPerception";
	Template.ItemCat = 'combatsim';
	Template.TradingPostValue = 50;
	Template.bAlwaysUnique = false;
	Template.Tier = 4;	
	Template.Abilities.AddItem('ABBTriggerHappy');
	Template.InventorySlot = eInvSlot_CombatSim;
	Template.BlackMarketTexts = default.PCSBlackMarketTexts;
	//Template.StatsToBoost.AddItem(eStat_Will);
	//Template.StatBoostPowerLevel = 1;

	return Template;
}