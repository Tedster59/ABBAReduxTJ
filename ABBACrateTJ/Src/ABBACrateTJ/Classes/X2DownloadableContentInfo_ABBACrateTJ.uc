//---------------------------------------------------------------------------------------
//  FILE:   XComDownloadableContentInfo_ABBArsenalForLWOTC.uc                                    
//           
//	Use the X2DownloadableContentInfo class to specify unique mod behavior when the 
//  player creates a new campaign or loads a saved game.
//  
//---------------------------------------------------------------------------------------
//  Copyright (c) 2016 Firaxis Games, Inc. All rights reserved.
//---------------------------------------------------------------------------------------

class X2DownloadableContentInfo_ABBACrateTJ extends X2DownloadableContentInfo config(ABBA_LootEntries);

var config array<LootTable> LootTables, LootEntry;

var config(ABBA_AdventBreakerRifle_Options) array<name> DisallowedAdventBreakerRifleWeaponUpgradeNames;
var config(ABBA_AdventCannon_Options) array<name> DisallowedAdventCannonWeaponUpgradeNames;
var config(ABBA_AdventShotgun_Options) array<name> DisallowedAdventShotgunWeaponUpgradeNames;
var config(ABBA_AdventScoutRifle_Options) array<name> DisallowedAdventScoutRifleWeaponUpgradeNames;

/// <summary>
/// This method is run if the player loads a saved game that was created prior to this DLC / Mod being installed, and allows the 
/// DLC / Mod to perform custom processing in response. This will only be called once the first time a player loads a save that was
/// create without the content installed. Subsequent saves will record that the content was installed.
/// </summary>
static event OnLoadedSavedGame()
{}

/// <summary>
/// Called every time a save is loaded directly into the strategy layer.
/// Repairs campaigns that were started with the original ABBArsenalForLWOTC. Does nothing if there is nothing to repair.
/// </summary>
static event OnLoadedSavedGameToStrategy()
{
	RefillLootCrateDecks();
	ConvertExoticLootCrates();
}

// The Enforcer Rifle, Breaker Rifle and Pistol used to be in the exotic (T1E/T2E/T3E) decks. Decks are saved in the
// player's profile and are only filled when the tech is first created, so add any weapons that are missing from them.
static private function RefillLootCrateDecks()
{
	local X2ItemTemplateManager	ItemMgr;
	local X2CardManager			CardMgr;
	local X2DataTemplate		DataTemplate;
	local X2ItemTemplate		ItemTemplate;
	local array<name>			DeckNames;
	local array<string>			CardLabels;
	local name					DeckName;

	ItemMgr = class'X2ItemTemplateManager'.static.GetItemTemplateManager();
	CardMgr = class'X2CardManager'.static.GetCardManager();

	DeckNames.AddItem('T1AdventWeaponLoot');
	DeckNames.AddItem('T2AdventWeaponLoot');
	DeckNames.AddItem('T3AdventWeaponLoot');

	foreach DeckNames(DeckName)
	{
		CardLabels.Length = 0;
		CardMgr.GetAllCardsInDeck(DeckName, CardLabels);

		foreach ItemMgr.IterateTemplates(DataTemplate, none)
		{
			ItemTemplate = X2ItemTemplate(DataTemplate);

			if (ItemTemplate != none
				&& ItemTemplate.RewardDecks.Find(DeckName) != INDEX_NONE
				&& CardLabels.Find(string(ItemTemplate.DataName)) == INDEX_NONE)
			{
				CardMgr.AddCardToDeck(DeckName, string(ItemTemplate.DataName));
				`log("Added" @ ItemTemplate.DataName @ "to reward deck" @ DeckName,, 'ABBACrateTJ');
			}
		}
	}
}

// Replaces leftover exotic crates, and Proving Ground projects that were opening one, with the standard ones of the same tier.
static private function ConvertExoticLootCrates()
{
	local XComGameStateHistory						History;
	local XComGameState								NewGameState;
	local XComGameState_HeadquartersXCom			XComHQ;
	local XComGameState_HeadquartersProjectResearch	ProjectState;
	local XComGameState_Item						ItemState, NewItemState;
	local XComGameState_Tech						TechState;
	local X2ItemTemplateManager						ItemMgr;
	local X2StrategyElementTemplateManager			StratMgr;
	local X2ItemTemplate							NewItemTemplate;
	local StateObjectReference						ItemRef, NewTechRef;
	local name										OldName, NewName;
	local int										Index;
	local bool										bChanged;

	History = `XCOMHISTORY;
	ItemMgr = class'X2ItemTemplateManager'.static.GetItemTemplateManager();
	StratMgr = class'X2StrategyElementTemplateManager'.static.GetStrategyElementTemplateManager();

	NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState("ABBACrateTJ: Convert exotic loot crates");
	XComHQ = XComGameState_HeadquartersXCom(History.GetSingleGameStateObjectForClass(class'XComGameState_HeadquartersXCom'));
	XComHQ = XComGameState_HeadquartersXCom(NewGameState.ModifyStateObject(class'XComGameState_HeadquartersXCom', XComHQ.ObjectID));

	for (Index = XComHQ.Inventory.Length - 1; Index >= 0; Index--)
	{
		ItemRef = XComHQ.Inventory[Index];
		ItemState = XComGameState_Item(History.GetGameStateForObjectID(ItemRef.ObjectID));
		if (ItemState == none)
		{
			continue;
		}

		OldName = ItemState.GetMyTemplateName();
		NewName = GetStandardCrateName(OldName);

		// If the old template still exists then the original mod is still active, so leave its crates alone.
		if (NewName == '' || ItemMgr.FindItemTemplate(OldName) != none)
		{
			continue;
		}

		NewItemTemplate = ItemMgr.FindItemTemplate(NewName);
		if (NewItemTemplate == none)
		{
			continue;
		}

		XComHQ.Inventory.Remove(Index, 1);
		NewGameState.RemoveStateObject(ItemRef.ObjectID);
		bChanged = true;

		if (ItemState.Quantity > 0)
		{
			NewItemState = NewItemTemplate.CreateInstanceFromTemplate(NewGameState);
			NewItemState.Quantity = ItemState.Quantity;
			XComHQ.PutItemInInventory(NewGameState, NewItemState);
		}

		`log("Converted" @ ItemState.Quantity @ OldName @ "to" @ NewName,, 'ABBACrateTJ');
	}

	for (Index = 0; Index < XComHQ.Projects.Length; Index++)
	{
		ProjectState = XComGameState_HeadquartersProjectResearch(History.GetGameStateForObjectID(XComHQ.Projects[Index].ObjectID));
		if (ProjectState == none)
		{
			continue;
		}

		TechState = XComGameState_Tech(History.GetGameStateForObjectID(ProjectState.ProjectFocus.ObjectID));
		if (TechState == none)
		{
			continue;
		}

		OldName = TechState.GetMyTemplateName();
		NewName = GetStandardTechName(OldName);
		if (NewName == '' || StratMgr.FindStrategyElementTemplate(OldName) != none)
		{
			continue;
		}

		NewTechRef = FindTechRef(NewName);
		if (NewTechRef.ObjectID == 0)
		{
			continue;
		}

		ProjectState = XComGameState_HeadquartersProjectResearch(NewGameState.ModifyStateObject(ProjectState.Class, ProjectState.ObjectID));
		ProjectState.ProjectFocus = NewTechRef;
		bChanged = true;

		`log("Converted project" @ OldName @ "to" @ NewName,, 'ABBACrateTJ');
	}

	if (bChanged)
	{
		`XCOMGAME.GameRuleset.SubmitGameState(NewGameState);
	}
	else
	{
		History.CleanupPendingGameState(NewGameState);
	}
}

static private function name GetStandardCrateName(name ExoticName)
{
	switch (ExoticName)
	{
		case 'T1EAdventWeaponLootCrate': return 'T1AdventWeaponLootCrate';
		case 'T2EAdventWeaponLootCrate': return 'T2AdventWeaponLootCrate';
		case 'T3EAdventWeaponLootCrate': return 'T3AdventWeaponLootCrate';
		default: return '';
	}
}

static private function name GetStandardTechName(name ExoticName)
{
	switch (ExoticName)
	{
		case 'UnlockT1EAdventLootCrate': return 'UnlockT1AdventLootCrate';
		case 'UnlockT2EAdventLootCrate': return 'UnlockT2AdventLootCrate';
		case 'UnlockT3EAdventLootCrate': return 'UnlockT3AdventLootCrate';
		case 'UnlockT1EAdventLootCrateFree': return 'UnlockT1AdventLootCrateFree';
		case 'UnlockT2EAdventLootCrateFree': return 'UnlockT2AdventLootCrateFree';
		case 'UnlockT3EAdventLootCrateFree': return 'UnlockT3AdventLootCrateFree';
		default: return '';
	}
}

static private function StateObjectReference FindTechRef(name TechName)
{
	local XComGameState_Tech	TechState;
	local StateObjectReference	EmptyRef;

	foreach `XCOMHISTORY.IterateByClassType(class'XComGameState_Tech', TechState)
	{
		if (TechState.GetMyTemplateName() == TechName)
		{
			return TechState.GetReference();
		}
	}

	return EmptyRef;
}

/// <summary>
/// Called when the player starts a new campaign while this DLC / Mod is installed
/// </summary>
static event InstallNewCampaign(XComGameState StartState)
{}

static event OnPostTemplatesCreated()

{
	AddLootTables();
}

static function AddLootTables()
{
	local X2LootTableManager	LootManager;
	local LootTable				LootBag;
	local LootTableEntry		Entry;
	
	LootManager = X2LootTableManager(class'Engine'.static.FindClassDefaultObject("X2LootTableManager"));

	Foreach default.LootEntry(LootBag)
	{
		if ( LootManager.default.LootTables.Find('TableName', LootBag.TableName) != INDEX_NONE )
		{
			foreach LootBag.Loots(Entry)
			{
				class'X2LootTableManager'.static.AddEntryStatic(LootBag.TableName, Entry, false);
			}
		}	
	}
}

static function bool CanWeaponApplyUpgrade(XComGameState_Item WeaponState, X2WeaponUpgradeTemplate UpgradeTemplate)
{
    local array<name> DisallowedWeaponUpgradeNames;
    local name DisallowedWeaponUpgradeName;

    switch (WeaponState.GetMyTemplateName())
    {
        case 'ABBA_ADVENT_BreakerRifle_CV':
        case 'ABBA_ADVENT_BreakerRifle_MG':
        case 'ABBA_ADVENT_BreakerRifle_BM':
            DisallowedWeaponUpgradeNames = default.DisallowedAdventBreakerRifleWeaponUpgradeNames;
            break;

        case 'ABBA_ADVENT_Cannon_CV':
        case 'ABBA_ADVENT_Cannon_MG':
        case 'ABBA_ADVENT_Cannon_BM':
            DisallowedWeaponUpgradeNames = default.DisallowedAdventCannonWeaponUpgradeNames;
            break;

        case 'ABBA_ADVENT_SHOTGUN_CV':
        case 'ABBA_ADVENT_SHOTGUN_MG':
        case 'ABBA_ADVENT_SHOTGUN_BM':
            DisallowedWeaponUpgradeNames = default.DisallowedAdventShotgunWeaponUpgradeNames;
            break;

        case 'ABBA_ADVENT_ScoutRifle_CV':
        case 'ABBA_ADVENT_ScoutRifle_MG':
        case 'ABBA_ADVENT_ScoutRifle_BM':
            DisallowedWeaponUpgradeNames = default.DisallowedAdventScoutRifleWeaponUpgradeNames;
            break;

        default:
            return true;
    }

    foreach DisallowedWeaponUpgradeNames(DisallowedWeaponUpgradeName)
    {
        if (InStr(string(UpgradeTemplate.DataName), string(DisallowedWeaponUpgradeName)) != INDEX_NONE)
        {
            return false;
        }
    }

    return true;
}


static function bool IsModActive(name ModName)
{
    local XComOnlineEventMgr    EventManager;
    local int                   Index;

    EventManager = `ONLINEEVENTMGR;

    for (Index = EventManager.GetNumDLC() - 1; Index >= 0; Index--) 
    {
        if (EventManager.GetDLCNames(Index) == ModName) 
        {
            return true;
        }
    }
    return false;
}