class X2DownloadableContentInfo_ABBAReduxTJ extends X2DownloadableContentInfo config(ABBA_LootEntries);

var config(ABBA_LMG_Options) array<name> DisallowedLMGWeaponUpgradeNames;
var config(ABBA_Shotgun_Options) array<name> DisallowedHuntingShotgunWeaponUpgradeNames;
var config(ABBA_SniperRifle_Options) array<name> DisallowedAutoSniperRifleWeaponUpgradeNames;
var config(ABBA_SniperRifle_Options) array<name> DisallowedLaserSniperRifleWeaponUpgradeNames;

var config array<LootTable> LootTables, LootEntry;
/// <summary>
/// This method is run if the player loads a saved game that was created prior to this DLC / Mod being installed, and allows the 
/// DLC / Mod to perform custom processing in response. This will only be called once the first time a player loads a save that was
/// create without the content installed. Subsequent saves will record that the content was installed.
/// </summary>
static event OnLoadedSavedGame()
{}

/// <summary>
/// Called when the player starts a new campaign while this DLC / Mod is installed
/// </summary>
static event InstallNewCampaign(XComGameState StartState)
{}

static event OnPostTemplatesCreated()

{
	AddLootTables();
}

static function FinalizeUnitAbilitiesForInit(XComGameState_Unit UnitState, out array<AbilitySetupData> SetupData, optional XComGameState StartState, optional XComGameState_Player PlayerState, optional bool bMultiplayerDisplay)
{
    local XComGameState_Item        ItemState;
    local X2AbilityTemplateManager  AbilityMgr;
    local AbilitySetupData          NewSetupData;
    local int Index;

    ItemState = UnitState.GetItemInSlot(eInvSlot_CombatSim);
    if (ItemState != none && ItemState.GetMyTemplateName() == 'ABBTriggerHappyPCS')
    {
        AbilityMgr = class'X2AbilityTemplateManager'.static.GetAbilityTemplateManager();
        ItemState = UnitState.GetItemInSlot(eInvSlot_PrimaryWeapon);
        if (ItemState != none)
        {
            for (Index = SetupData.Length - 1; Index >= 0; Index--)
            {
                if (SetupData[Index].TemplateName == 'ABBSpray' && SetupData[Index].SourceWeaponRef == ItemState.GetReference())
                {
                    // Unit already has Spray attached to the weapon
                    NewSetupData.TemplateName = 'ABBTriggerHappy';
                    NewSetupData.Template = AbilityMgr.FindAbilityTemplate('ABBTriggerHappy');
                    NewSetupData.SourceWeaponRef = ItemState.GetReference();
                    SetupData.AddItem(NewSetupData);
                    return;
                }
            }

            // If we're still here, this unit doesn't have Spray yet, so add Spray to soldier's primary weapon instead
            NewSetupData.TemplateName = 'ABBSpray';
            NewSetupData.Template = AbilityMgr.FindAbilityTemplate('ABBSpray');
            NewSetupData.SourceWeaponRef = ItemState.GetReference();
            SetupData.AddItem(NewSetupData);
        }
    }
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

static function bool CanWeaponApplyUpgrade(XComGameState_Item WeaponState, X2WeaponUpgradeTemplate UpgradeTemplate)
{
	local name DisallowedLMGUpgradeName;
	local name DisallowedHuntingShotgunUpgradeName;
	local name DisallowedAutoSniperRifleUpgradeName;
	local name DisallowedLaserSniperRifleUpgradeName;

	switch (WeaponState.GetMyTemplateName())
	{
		case 'ABBA_LMG_CV':
		case 'ABBA_LMG_LASER':
		case 'ABBA_LMG_PLASMA':
		case 'ABBA_LMG_LASERM2':
		case 'ABBA_LMG_PLASMAM2':
			foreach default.DisallowedLMGWeaponUpgradeNames(DisallowedLMGUpgradeName)
			{
				if (InStr(UpgradeTemplate.DataName, DisallowedLMGUpgradeName) > INDEX_NONE)
				{
					return false;
				}
			}
			return true;

		case 'ABBA_SHOTGUN_CV':
		case 'ABBA_SHOTGUN_LASER':
		case 'ABBA_SHOTGUN_PLASMA':
		case 'ABBA_SHOTGUN_LASERM2':
		case 'ABBA_SHOTGUN_PLASMAM2':
			foreach default.DisallowedHuntingShotgunWeaponUpgradeNames(DisallowedHuntingShotgunUpgradeName)
			{
				if (InStr(UpgradeTemplate.DataName, DisallowedHuntingShotgunUpgradeName) > INDEX_NONE)
				{
					return false;
				}
			}
			return true;

		case 'ABBA_SNIPERRIFLE_CV':
		case 'ABBA_SNIPERRIFLE_PLASMA':
		case 'ABBA_SNIPERRIFLE_PLASMAM2':
			foreach default.DisallowedAutoSniperRifleWeaponUpgradeNames(DisallowedAutoSniperRifleUpgradeName)
			{
				if (InStr(UpgradeTemplate.DataName, DisallowedAutoSniperRifleUpgradeName) > INDEX_NONE)
				{
					return false;
				}
			}
			return true;

		case 'ABBA_SNIPERRIFLE_LASER':
		case 'ABBA_SNIPERRIFLE_LASERM2':
			foreach default.DisallowedLaserSniperRifleWeaponUpgradeNames(DisallowedLaserSniperRifleUpgradeName)
			{
				if (InStr(UpgradeTemplate.DataName, DisallowedLaserSniperRifleUpgradeName) > INDEX_NONE)
				{
					return false;
				}
			}
			return true;

		default:
			return true;
	}
	return true;
}

//---------------------------------------------------------------------------------------
//-------------------------------- DEBUG CONSOLE COMMANDS -------------------------------
//---------------------------------------------------------------------------------------

/// <summary>
/// Console command: AddAllABBAItems [Quantity]
/// Adds every item created by ABBAReduxTJ and ABBACrateTJ to the XCOM HQ inventory. Strategy layer only.
/// Items are found by the package that created them, so new items are included automatically.
/// </summary>
exec function AddAllABBAItems(optional int Quantity = 1)
{
	local X2DataTemplate DataTemplate;
	local X2ItemTemplate ItemTemplate;
	local XComGameState NewGameState;
	local XComGameState_HeadquartersXCom XComHQ;
	local XComGameState_Item ItemState;
	local int NumAdded, NumSkipped;

	if (`HQGAME == none)
	{
		class'Helpers'.static.OutputMsg("AddAllABBAItems: only works on the strategy layer.");
		return;
	}

	if (Quantity < 1)
	{
		class'Helpers'.static.OutputMsg("AddAllABBAItems: Quantity must be at least 1.");
		return;
	}

	NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState("CHEAT: AddAllABBAItems");
	XComHQ = `XCOMHQ;
	XComHQ = XComGameState_HeadquartersXCom(NewGameState.ModifyStateObject(class'XComGameState_HeadquartersXCom', XComHQ.ObjectID));

	foreach class'X2ItemTemplateManager'.static.GetItemTemplateManager().IterateTemplates(DataTemplate, none)
	{
		ItemTemplate = X2ItemTemplate(DataTemplate);
		if (ItemTemplate == none || !IsABBATemplate(ItemTemplate))
		{
			continue;
		}

		if (ItemTemplate.bInfiniteItem)
		{
			// PutItemInInventory() discards infinite items, so add them directly. They will be missing
			// if the campaign was started before the mod was installed.
			if (XComHQ.HasItem(ItemTemplate))
			{
				NumSkipped++;
				continue;
			}
			ItemState = ItemTemplate.CreateInstanceFromTemplate(NewGameState);
			XComHQ.AddItemToHQInventory(ItemState);
		}
		else
		{
			ItemState = ItemTemplate.CreateInstanceFromTemplate(NewGameState);
			ItemState.Quantity = Quantity;
			XComHQ.PutItemInInventory(NewGameState, ItemState);
		}

		`log("AddAllABBAItems: added" @ ItemTemplate.DataName,, 'ABBAReduxTJ');
		NumAdded++;
	}

	if (NumAdded > 0)
	{
		`XCOMGAME.GameRuleset.SubmitGameState(NewGameState);
	}
	else
	{
		`XCOMHISTORY.CleanupPendingGameState(NewGameState);
	}

	class'Helpers'.static.OutputMsg("AddAllABBAItems: added" @ NumAdded @ "items," @ NumSkipped @ "infinite items already owned.");
}

static private function bool IsABBATemplate(X2ItemTemplate ItemTemplate)
{
	local string ClassPath;

	// e.g. "ABBAReduxTJ.X2Item_ABBA_LMG"
	ClassPath = PathName(ItemTemplate.ClassThatCreatedUs);

	return Left(ClassPath, Len("ABBAReduxTJ.")) ~= "ABBAReduxTJ."
		|| Left(ClassPath, Len("ABBACrateTJ.")) ~= "ABBACrateTJ.";
}
