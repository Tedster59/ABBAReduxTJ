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
    local AbilitySetupData             NewSetupData;
    local XComGameState_Item        ItemState;
    local X2AbilityTemplateManager  AbilityTemplateManager;
    local int Index;
    
    ItemState = UnitState.GetItemInSlot(eInvSlot_CombatSim);
    
    if (ItemState.GetMyTemplateName() == 'ABBTriggerHappyPCS')
    {
        AbilityTemplateManager = class'X2AbilityTemplateManager'.static.GetAbilityTemplateManager();    
            
        for (Index = SetupData.Length - 1; Index >= 0; Index--)
        {
            if (SetupData[Index].TemplateName == 'ABBSpray')
            {
                // Unit already has Spray attached to a weapon

                
                NewSetupData.TemplateName = 'ABBTriggerHappyBonus';
                NewSetupData.Template = AbilityTemplateManager.FindAbilityTemplate('ABBTriggerHappyBonus');
                SetupData.AddItem(NewSetupData);
                
                return;
            }
        }
    
        //    If we're still here, this unit doesn't have Spray yet, so add Spray to soldier's primary weapon instead
        ItemState = UnitState.GetItemInSlot(eInvSlot_PrimaryWeapon);    
        
        //    Provided they have one
        if (ItemState != none)
        {
        
            NewSetupData.TemplateName = 'ABBNonCannonSpray';
            NewSetupData.Template = AbilityTemplateManager.FindAbilityTemplate('ABBNonCannonSpray');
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