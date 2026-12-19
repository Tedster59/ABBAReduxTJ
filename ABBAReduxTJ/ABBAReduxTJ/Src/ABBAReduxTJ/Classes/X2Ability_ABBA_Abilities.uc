class X2Ability_ABBA_Abilities extends X2Ability config (ABBA_Ability_Options);

var config(ABBA_Pistol_Options) int ABBA_PISTOL_CCS_RANGE;
var config(ABBA_Pistol_Options) int ABBA_PISTOL_CCS_ACTIVATIONS_PER_TURN;
var config(ABBA_Pistol_Options) int ABBA_PISTOL_DOGPILE_RANGE;

var config(ABBA_MiscWeapons_Options) int ABB_BODYHARVEST_COOLDOWN;
var config(ABBA_MiscWeapons_Options) int ABB_MUTILATE_COOLDOWN;

var config int ABBSpray_AimModifier;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	Templates.AddItem(ABBPistolCloseCombatSpecialist());
	Templates.AddItem(ABBPistolCloseCombatSpecialistPassive());
	Templates.AddItem(AddABBPistolDogpile());
	Templates.AddItem(AddABBPistolAvenger());
    Templates.AddItem(AddABBPistolAvengerAttack());
    Templates.AddItem(AddABBPistolReturnFire());
    Templates.AddItem(AddABBPistolReturnFireAttack());
	
	Templates.AddItem(AddSingleReloadAbility());
	Templates.AddItem(AddFullReloadAbility());
	Templates.AddItem(AddFullReloadCannonAbility());
	
	Templates.AddItem(ABBBodyHarvest());
	Templates.AddItem(ABBMutilate());
	
	Templates.AddItem(EasyHandling());

	Templates.AddItem(AddABBSprayAbility());
	Templates.AddItem(AddABBTriggerHappy());
	Templates.AddItem(AddABBTriggerHappyBonus());

	Templates.AddItem(AddABBBothBarrels());

	Templates.AddItem(AddABBAntiMaterialCover());

	Templates.AddItem(AddABBLunarEclipse());
	Templates.AddItem(AddABBSolarEclipse());

	Templates.AddItem(AddABBTraitorsBrand());

	Templates.AddItem(AddABBSMGAmbush());

	Templates.AddItem(AddABBMarauder());

	Templates.AddItem(AddABBAssassin());
    Templates.AddItem(AddABBAssassinTrigger());

	return Templates;
}

//Pistol CCS Shot (Reflex Shot)
static function X2AbilityTemplate ABBPistolCloseCombatSpecialist()
{
    local X2AbilityTemplate                         Template;
    local X2AbilityToHitCalc_StandardAim            ToHitCalc;
    local X2AbilityTarget_Single                    SingleTarget;
    local X2AbilityTrigger_EventListener            Trigger;
    local X2Condition_Visibility                    VisibilityCondition;
    local X2Condition_UnitProperty                  UnitPropertyCondition;
    local X2Condition_UnitEffects                   SuppressedCondition;
    local X2Condition_UnitValue                     ValueCondition;
    local X2Effect_IncrementUnitValue               UnitValueEffect;
    local X2Effect_Persistent                       BladestormTargetEffect;
    local X2Condition_UnitEffectsWithAbilitySource  BladestormTargetCondition;
    local X2AbilityCost_Ammo                        AmmoCost;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBPistolCloseCombatSpecialist');

    Template.IconImage = "img:///UILibrary_LW_PerkPack.LW_AbilityCloseCombatSpecialist";
    Template.AbilitySourceName = 'eAbilitySource_Perk'; 
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Offensive;
    Template.DisplayTargetHitChance = true;
    Template.bUniqueSource = true;

    Template.bCrossClassEligible = false;

    ToHitCalc = new class'X2AbilityToHitCalc_StandardAim';
    ToHitCalc.bReactionFire = true;
    Template.AbilityToHitCalc = ToHitCalc;

    SingleTarget = new class'X2AbilityTarget_Single';
    SingleTarget.OnlyIncludeTargetsInsideWeaponRange = true;
    Template.AbilityTargetStyle = SingleTarget;

    Template.TargetingMethod = class'X2TargetingMethod_OverTheShoulder';

    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'ObjectMoved';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_None;
    Trigger.ListenerData.EventFn = class'XComGameState_Ability'.static.TypicalOverwatchListener;
    Template.AbilityTriggers.AddItem(Trigger);

    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'AbilityActivated';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_None;
    Trigger.ListenerData.EventFn = class'XComGameState_Ability'.static.TypicalAttackListener;
    Template.AbilityTriggers.AddItem(Trigger);

    VisibilityCondition = new class'X2Condition_Visibility';
    VisibilityCondition.bRequireGameplayVisible = true;
    VisibilityCondition.bDisablePeeksOnMovement = true;
    VisibilityCondition.bAllowSquadsight = false;
    Template.AbilityTargetConditions.AddItem(VisibilityCondition);

    UnitPropertyCondition = new class'X2Condition_UnitProperty';
    UnitPropertyCondition.ExcludeDead = true;
    UnitPropertyCondition.ExcludeSquadmates = true;
    UnitPropertyCondition.RequireWithinRange = true;
    UnitPropertyCondition.WithinRange = default.ABBA_PISTOL_CCS_RANGE;
    Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
    Template.AbilityTargetConditions.AddItem(class'X2Ability_DefaultAbilitySet'.static.OverwatchTargetEffectsCondition());

    UnitPropertyCondition = new class'X2Condition_UnitProperty';
    UnitPropertyCondition.ExcludeConcealed = true;
    Template.AbilityShooterConditions.AddItem(UnitPropertyCondition);
    Template.AbilityShooterConditions.AddItem(new class'X2Condition_NotItsOwnTurn');
    Template.AddShooterEffectExclusions();

    SuppressedCondition = new class'X2Condition_UnitEffects';
    SuppressedCondition.AddExcludeEffect(class'X2Effect_Suppression'.default.EffectName, 'AA_UnitIsSuppressed');
    // SuppressedCondition.AddExcludeEffect(class'X2Effect_AreaSuppression'.default.EffectName, 'AA_UnitIsSuppressed');
    SuppressedCondition.AddExcludeEffect('AreaSuppression', 'AA_UnitIsSuppressed'); // Not building against LWOTC
    Template.AbilityShooterConditions.AddItem(SuppressedCondition);

    ValueCondition = new class'X2Condition_UnitValue';
    ValueCondition.AddCheckValue('ABBA_PISTOL_CCS_COUNTER', default.ABBA_PISTOL_CCS_ACTIVATIONS_PER_TURN, eCheck_LessThan);
    Template.AbilityShooterConditions.AddItem(ValueCondition);

    UnitValueEffect = new class'X2Effect_IncrementUnitValue';
    UnitValueEffect.UnitName = 'ABBA_PISTOL_CCS_COUNTER';
    UnitValueEffect.NewValueToSet = 1;
    UnitValueEffect.CleanupType = eCleanup_BeginTurn;
    UnitValueEffect.SetupEffectOnShotContextResult(true, true);
    Template.AddShooterEffect(UnitValueEffect);

    BladestormTargetEffect = new class'X2Effect_Persistent';
    BladestormTargetEffect.EffectName = 'ABBA_PISTOL_CCS_MARKTARGET';
    BladestormTargetEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnBegin);
    BladestormTargetEffect.bUseSourcePlayerState = true;
    BladestormTargetEffect.SetupEffectOnShotContextResult(true, true);
    Template.AddTargetEffect(BladestormTargetEffect);

    BladestormTargetCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
    BladestormTargetCondition.AddExcludeEffect('ABBA_PISTOL_CCS_MARKTARGET', 'AA_DuplicateEffectIgnored');
    Template.AbilityTargetConditions.AddItem(BladestormTargetCondition);

    AmmoCost = new class'X2AbilityCost_Ammo';
    AmmoCost.iAmmo = 1;
    Template.AbilityCosts.AddItem(AmmoCost);

    // Pistols don't apply these effects
    // Template.AddTargetEffect(class'X2Ability_GrenadierAbilitySet'.static.HoloTargetEffect());
    // Template.AddTargetEffect(class'X2Ability_GrenadierAbilitySet'.static.ShredderDamageEffect());

    // Instead, they apply a standard damage effect
    Template.AddTargetEffect(new class'X2Effect_ApplyWeaponDamage');

    Template.AddTargetEffect(default.WeaponUpgradeMissDamage);

    Template.bAllowAmmoEffects = true;
    Template.bAllowBonusWeaponEffects = true;

    Template.bAllowFreeFireWeaponUpgrade = true;

    // Pistols don't apply Holo Targeting
    // Template.AssociatedPassives.AddItem('HoloTargeting');

    Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
        
    Template.CinescriptCameraType = "StandardGunFiring";
    Template.bUsesFiringCamera = true;

    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

    Template.bDisplayInUITooltip = true;
    Template.bDisplayInUITacticalText = true;

    Template.bShowActivation = true;
    Template.bFrameEvenWhenUnitIsHidden = true;

    Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
    Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
    Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;

    Template.AdditionalAbilities.AddItem('ABBPistolCloseCombatSpecialistPassive');

    return Template;
}

//Pistol CCS Shot (Reflex Shot)
static function X2AbilityTemplate ABBPistolCloseCombatSpecialistPassive()
{
    local X2AbilityTemplate         Template;
    local X2Effect_Persistent       Effect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBPistolCloseCombatSpecialistPassive');

    Template.IconImage = "img:///UILibrary_LW_PerkPack.LW_AbilityCloseCombatSpecialist";
    Template.AbilitySourceName = 'eAbilitySource_Perk';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.bIsPassive = true;
    Template.bUniqueSource = true;

    Template.bCrossClassEligible = false;

    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);

    Effect = new class'X2Effect_Persistent';
    Effect.EffectName = 'ABBA_Pistol_CCS_Passive';
    Effect.BuildPersistentEffect(1, true, false);
    Effect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName, Template.GetMyHelpText(), Template.IconImage,,, Template.AbilitySourceName);
    Template.AddTargetEffect(Effect);

    return Template;
}

//Single Reload
static function X2AbilityTemplate AddSingleReloadAbility()
{
	local X2AbilityTemplate                 Template;	
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty          ShooterPropertyCondition;
	local X2Condition_AbilitySourceWeapon   WeaponCondition;
	local X2AbilityTrigger_PlayerInput      InputTrigger;
	local array<name>                       SkipExclusions;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'SingleReload');
	
	Template.bDontDisplayInAbilitySummary = false;
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	Template.AbilityCosts.AddItem(ActionPointCost);

	ShooterPropertyCondition = new class'X2Condition_UnitProperty';	
	ShooterPropertyCondition.ExcludeDead = true;                    //Can't reload while dead
	Template.AbilityShooterConditions.AddItem(ShooterPropertyCondition);
	WeaponCondition = new class'X2Condition_AbilitySourceWeapon';
	WeaponCondition.WantsReload = true;
	Template.AbilityShooterConditions.AddItem(WeaponCondition);
	Template.DefaultKeyBinding = class'UIUtilities_Input'.const.FXS_KEY_R;

	SkipExclusions.AddItem(class'X2AbilityTemplateManager'.default.DisorientedName);
	Template.AddShooterEffectExclusions(SkipExclusions);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	Template.AbilityToHitCalc = default.DeadEye;
	
	Template.AbilityTargetStyle = default.SelfTarget;
	
	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_ShowIfAvailable;
	Template.IconImage = "img:///BetterIcons.Perks.SingleReload";
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.RELOAD_PRIORITY;
	Template.bNoConfirmationWithHotKey = true;
	Template.bDisplayInUITooltip = true;
	Template.bDisplayInUITacticalText = true;
	Template.DisplayTargetHitChance = false;

	Template.ActivationSpeech = 'Reloading';

	Template.BuildNewGameStateFn = SingleReloadAbility_BuildGameState;
	Template.BuildVisualizationFn = SingleReloadAbility_BuildVisualization;

	ActionPointCost.iNumPoints = 1;
	Template.Hostility = eHostility_Neutral;

	Template.CinescriptCameraType="GenericAccentCam";
	Template.OverrideAbilityAvailabilityFn = Reload_OverrideAbilityAvailability;

	return Template;	
}

//Full Reload
static function X2AbilityTemplate AddFullReloadAbility()
{
	local X2AbilityTemplate                 Template;	
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty          ShooterPropertyCondition;
	local X2Condition_AbilitySourceWeapon   WeaponCondition;
	local X2AbilityTrigger_PlayerInput      InputTrigger;
	local array<name>                       SkipExclusions;
	local X2Condition_UnitInventory			InventoryCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'FullReload');
	
	Template.bDontDisplayInAbilitySummary = false;
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 2;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);

	ShooterPropertyCondition = new class'X2Condition_UnitProperty';	
	ShooterPropertyCondition.ExcludeDead = true;                    //Can't reload while dead
	Template.AbilityShooterConditions.AddItem(ShooterPropertyCondition);
	WeaponCondition = new class'X2Condition_AbilitySourceWeapon';
	WeaponCondition.WantsReload = true;
	Template.AbilityShooterConditions.AddItem(WeaponCondition);

	SkipExclusions.AddItem(class'X2AbilityTemplateManager'.default.DisorientedName);
	Template.AddShooterEffectExclusions(SkipExclusions);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	InventoryCondition = new class'X2Condition_UnitInventory';
	InventoryCondition.RelevantSlot=eInvSlot_PrimaryWeapon;
	InventoryCondition.RequireWeaponCategory = 'shotgun';
	Template.AbilityShooterConditions.AddItem(InventoryCondition);

	Template.AbilityToHitCalc = default.DeadEye;
	
	Template.AbilityTargetStyle = default.SelfTarget;
	
	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_ShowIfAvailable;
	Template.IconImage = "img:///BetterIcons.Perks.FullReload";
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.RELOAD_PRIORITY;
	Template.bNoConfirmationWithHotKey = true;
	Template.bDisplayInUITooltip = true;
	Template.bDisplayInUITacticalText = true;
	Template.DisplayTargetHitChance = false;

	Template.ActivationSpeech = 'Reloading';

	Template.BuildNewGameStateFn = FullReloadAbility_BuildGameState;
	Template.BuildVisualizationFn = SingleReloadAbility_BuildVisualization;

	Template.Hostility = eHostility_Neutral;

	Template.CinescriptCameraType="GenericAccentCam";
	//Template.OverrideAbilityAvailabilityFn = Reload_OverrideAbilityAvailability;

	return Template;	
}

//Full Reload
static function X2AbilityTemplate AddFullReloadCannonAbility()
{
	local X2AbilityTemplate                 Template;	
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty          ShooterPropertyCondition;
	local X2Condition_AbilitySourceWeapon   WeaponCondition;
	local X2AbilityTrigger_PlayerInput      InputTrigger;
	local array<name>                       SkipExclusions;
	local X2Condition_UnitInventory			InventoryCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'FullReloadCannon');
	
	Template.bDontDisplayInAbilitySummary = false;
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 2;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);

	ShooterPropertyCondition = new class'X2Condition_UnitProperty';	
	ShooterPropertyCondition.ExcludeDead = true;                    //Can't reload while dead
	Template.AbilityShooterConditions.AddItem(ShooterPropertyCondition);
	WeaponCondition = new class'X2Condition_AbilitySourceWeapon';
	WeaponCondition.WantsReload = true;
	Template.AbilityShooterConditions.AddItem(WeaponCondition);
	Template.DefaultKeyBinding = class'UIUtilities_Input'.const.FXS_KEY_R;

	SkipExclusions.AddItem(class'X2AbilityTemplateManager'.default.DisorientedName);
	Template.AddShooterEffectExclusions(SkipExclusions);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	InventoryCondition = new class'X2Condition_UnitInventory';
	InventoryCondition.RelevantSlot=eInvSlot_PrimaryWeapon;
	InventoryCondition.RequireWeaponCategory = 'cannon';
	Template.AbilityShooterConditions.AddItem(InventoryCondition);

	Template.AbilityToHitCalc = default.DeadEye;
	
	Template.AbilityTargetStyle = default.SelfTarget;
	
	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_ShowIfAvailable;
	Template.IconImage = "img:///BetterIcons.Perks.CannonReload";
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.RELOAD_PRIORITY;
	Template.bNoConfirmationWithHotKey = true;
	Template.bDisplayInUITooltip = true;
	Template.bDisplayInUITacticalText = true;
	Template.DisplayTargetHitChance = false;

	Template.ActivationSpeech = 'Reloading';

	Template.BuildNewGameStateFn = FullReloadCannonAbility_BuildGameState;
	Template.BuildVisualizationFn = SingleReloadAbility_BuildVisualization;

	Template.Hostility = eHostility_Neutral;

	Template.CinescriptCameraType="GenericAccentCam";
	//Template.OverrideAbilityAvailabilityFn = Reload_OverrideAbilityAvailability;

	return Template;	
}

function Reload_OverrideAbilityAvailability(out AvailableAction Action, XComGameState_Ability AbilityState, XComGameState_Unit OwnerState)
{
	if (Action.AvailableCode == 'AA_Success')
	{
		if (AbilityState.GetSourceWeapon().Ammo == 0)
			Action.ShotHUDPriority = class'UIUtilities_Tactical'.const.MUST_RELOAD_PRIORITY;
	}
}

simulated function XComGameState SingleReloadAbility_BuildGameState( XComGameStateContext Context )
{
	local XComGameState NewGameState;
	local XComGameState_Unit UnitState;
	local XComGameStateContext_Ability AbilityContext;
	local XComGameState_Ability AbilityState;
	local XComGameState_Item WeaponState, NewWeaponState;

	NewGameState = `XCOMHISTORY.CreateNewGameState(true, Context);	
	AbilityContext = XComGameStateContext_Ability(Context);	
	AbilityState = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID( AbilityContext.InputContext.AbilityRef.ObjectID ));

	WeaponState = AbilityState.GetSourceWeapon();
	NewWeaponState = XComGameState_Item(NewGameState.CreateStateObject(class'XComGameState_Item', WeaponState.ObjectID));

	UnitState = XComGameState_Unit(NewGameState.CreateStateObject(class'XComGameState_Unit', AbilityContext.InputContext.SourceObject.ObjectID));	

	//  check for free reload upgrade
	//bFreeReload = false;
	//WeaponUpgrades = WeaponState.GetMyWeaponUpgradeTemplates();
	//for (i = 0; i < WeaponUpgrades.Length; ++i)
	//{
		//if (WeaponUpgrades[i].FreeReloadCostFn != none && WeaponUpgrades[i].FreeReloadCostFn(WeaponUpgrades[i], AbilityState, UnitState))
		//{
			//bFreeReload = true;
			//break;
		//}
	//}
	//if (!bFreeReload)
	AbilityState.GetMyTemplate().ApplyCost(AbilityContext, AbilityState, UnitState, NewWeaponState, NewGameState);	

	//  refill the weapon's ammo	
	NewWeaponState.Ammo = WeaponState.Ammo+1;
	
	NewGameState.AddStateObject(UnitState);
	NewGameState.AddStateObject(NewWeaponState);

	return NewGameState;	
}

simulated function XComGameState FullReloadAbility_BuildGameState( XComGameStateContext Context )
{
	local XComGameState NewGameState;
	local XComGameState_Unit UnitState;
	local XComGameStateContext_Ability AbilityContext;
	local XComGameState_Ability AbilityState;
	local XComGameState_Item WeaponState, NewWeaponState;

	NewGameState = `XCOMHISTORY.CreateNewGameState(true, Context);	
	AbilityContext = XComGameStateContext_Ability(Context);	
	AbilityState = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID( AbilityContext.InputContext.AbilityRef.ObjectID ));

	WeaponState = AbilityState.GetSourceWeapon();
	NewWeaponState = XComGameState_Item(NewGameState.ModifyStateObject(class'XComGameState_Item', WeaponState.ObjectID));

	UnitState = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', AbilityContext.InputContext.SourceObject.ObjectID));	

	////  check for free reload upgrade
	//bFreeReload = false;
	//WeaponUpgrades = WeaponState.GetMyWeaponUpgradeTemplates();
	//for (i = 0; i < WeaponUpgrades.Length; ++i)
	//{
		//if (WeaponUpgrades[i].FreeReloadCostFn != none && WeaponUpgrades[i].FreeReloadCostFn(WeaponUpgrades[i], AbilityState, UnitState))
		//{
			//bFreeReload = true;
			//break;
		//}
	//}
	//if (!bFreeReload)
	AbilityState.GetMyTemplate().ApplyCost(AbilityContext, AbilityState, UnitState, NewWeaponState, NewGameState);	

	//  refill the weapon's ammo	
	NewWeaponState.Ammo = NewWeaponState.GetClipSize();
	
	return NewGameState;	
}

simulated function XComGameState FullReloadCannonAbility_BuildGameState( XComGameStateContext Context )
{
	local XComGameState NewGameState;
	local XComGameState_Unit UnitState;
	local XComGameStateContext_Ability AbilityContext;
	local XComGameState_Ability AbilityState;
	local XComGameState_Item WeaponState, NewWeaponState;
	local array<X2WeaponUpgradeTemplate> WeaponUpgrades;
	local bool bFreeReload;
	local int i;

	NewGameState = `XCOMHISTORY.CreateNewGameState(true, Context);	
	AbilityContext = XComGameStateContext_Ability(Context);	
	AbilityState = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID( AbilityContext.InputContext.AbilityRef.ObjectID ));

	WeaponState = AbilityState.GetSourceWeapon();
	NewWeaponState = XComGameState_Item(NewGameState.ModifyStateObject(class'XComGameState_Item', WeaponState.ObjectID));

	UnitState = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', AbilityContext.InputContext.SourceObject.ObjectID));	

	//  check for free reload upgrade
	bFreeReload = false;
	WeaponUpgrades = WeaponState.GetMyWeaponUpgradeTemplates();
	for (i = 0; i < WeaponUpgrades.Length; ++i)
	{
		if (WeaponUpgrades[i].FreeReloadCostFn != none && WeaponUpgrades[i].FreeReloadCostFn(WeaponUpgrades[i], AbilityState, UnitState))
		{
			bFreeReload = true;
			break;
		}
	}
	if (!bFreeReload)
		AbilityState.GetMyTemplate().ApplyCost(AbilityContext, AbilityState, UnitState, NewWeaponState, NewGameState);	

	//  refill the weapon's ammo	
	NewWeaponState.Ammo = NewWeaponState.GetClipSize();
	
	return NewGameState;	
}


simulated function SingleReloadAbility_BuildVisualization(XComGameState VisualizeGameState)
{
	local XComGameStateHistory History;
	local XComGameStateContext_Ability  Context;
	local StateObjectReference          ShootingUnitRef;	
	local X2Action_PlayAnimation		PlayAnimation;

	local VisualizationActionMetadata        EmptyTrack;
	local VisualizationActionMetadata        ActionMetadata;

	local XComGameState_Ability Ability;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyover;

	History = `XCOMHISTORY;

	Context = XComGameStateContext_Ability(VisualizeGameState.GetContext());
	ShootingUnitRef = Context.InputContext.SourceObject;

	//Configure the visualization track for the shooter
	//****************************************************************************************
	ActionMetadata = EmptyTrack;
	ActionMetadata.StateObject_OldState = History.GetGameStateForObjectID(ShootingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
	ActionMetadata.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(ShootingUnitRef.ObjectID);
	ActionMetadata.VisualizeActor = History.GetVisualizer(ShootingUnitRef.ObjectID);
					
	PlayAnimation = X2Action_PlayAnimation(class'X2Action_PlayAnimation'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded));
	PlayAnimation.Params.AnimName = 'HL_Reload';
	//if (class'X2DownloadableContentInfo_ABBArsenalForLWOTC'.static.IsModActive('ABBASingleReloadAnims'))
	//{
	//PlayAnimation.Params.AnimName = 'HL_SingleReload';
	//}
	Ability = XComGameState_Ability(History.GetGameStateForObjectID(Context.InputContext.AbilityRef.ObjectID));
	SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded));
	SoundAndFlyOver.SetSoundAndFlyOverParameters(None, "", Ability.GetMyTemplate().ActivationSpeech, eColor_Good);

		//****************************************************************************************
}

//Body Harvest
static function X2AbilityTemplate ABBBodyHarvest()
{
	local X2AbilityTemplate                 Template;
	//local X2AbilityToHitCalc_StandardMelee  StandardMelee;
	local X2Effect_ApplyWeaponDamage        WeaponDamageEffect;
	local array<name>                       SkipExclusions;
	local X2Condition_UnitProperty			UnitPropertyCondition;
	local X2Condition_UnitStatCheck			UnitStatCheckCondition;
	local X2AbilityCooldown					Cooldown;	

	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBBodyHarvest');	

	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_AlwaysShow;
	Template.BuildNewGameStateFn = TypicalMoveEndAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalMoveEndAbility_BuildInterruptGameState;	
	Template.CinescriptCameraType = "Ranger_Reaper";
	Template.IconImage = "img:///BetterIcons.Perks.Hamstring";
	Template.bHideOnClassUnlock = false;
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;
	Template.AbilityConfirmSound = "TacticalUI_SwordConfirm";

	Cooldown = new class'X2AbilityCooldown';
    Cooldown.iNumTurns = default.ABB_BODYHARVEST_COOLDOWN;
    Template.AbilityCooldown = Cooldown;

	Template.AbilityCosts.AddItem(default.FreeActionCost);
	
	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityTargetStyle = new class'X2AbilityTarget_MovingMelee';
	Template.TargetingMethod = class'X2TargetingMethod_MeleePath';
	
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityTriggers.AddItem(new class'X2AbilityTrigger_EndOfMove');

	// Target Conditions
	//
	Template.AbilityTargetConditions.AddItem(default.LivingHostileTargetProperty);
	Template.AbilityTargetConditions.AddItem(default.MeleeVisibilityCondition);

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeFullHealth = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	UnitStatCheckCondition = new class'X2Condition_UnitStatCheck';
	UnitStatCheckCondition.AddCheckStat(eStat_HP, 3, eCheck_LessThanOrEqual);
	Template.AbilityTargetConditions.AddItem(UnitStatCheckCondition);

	// Shooter Conditions
	//
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	SkipExclusions.AddItem(class'X2StatusEffects'.default.BurningName);
	Template.AddShooterEffectExclusions(SkipExclusions);

	// Damage Effect
	//
	WeaponDamageEffect = new class'X2Effect_ApplyWeaponDamage';
	Template.AddTargetEffect(WeaponDamageEffect);

	Template.bAllowBonusWeaponEffects = true;
	Template.bSkipMoveStop = true;
	
	// Voice events
	//
	Template.SourceMissSpeech = 'SwordMiss';

	Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.MeleeLostSpawnIncreasePerUse;
	Template.bFrameEvenWhenUnitIsHidden = true;

	return Template;
}

//mutilate
static function X2AbilityTemplate ABBMutilate()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityToHitCalc_StandardMelee  StandardMelee;
	local X2Effect_ApplyWeaponDamage        WeaponDamageEffect;
	local array<name>                       SkipExclusions;
	local X2AbilityCooldown                 Cooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBMutilate');	

	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_AlwaysShow;
	Template.BuildNewGameStateFn = TypicalMoveEndAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalMoveEndAbility_BuildInterruptGameState;	
	Template.CinescriptCameraType = "Ranger_Reaper";
	Template.IconImage = "img:///BetterIcons.Perks.Hamstring";
	Template.bHideOnClassUnlock = false;
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;
	Template.AbilityConfirmSound = "TacticalUI_SwordConfirm";

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.ABB_MUTILATE_COOLDOWN;
	Template.AbilityCooldown = Cooldown;
	
	StandardMelee = new class'X2AbilityToHitCalc_StandardMelee';
	StandardMelee.bHitsAreCrits = true;
	StandardMelee.BuiltInCritMod = 100;
	Template.AbilityToHitCalc = StandardMelee;

	Template.AbilityTargetStyle = new class'X2AbilityTarget_MovingMelee';
	Template.TargetingMethod = class'X2TargetingMethod_MeleePath';
	
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityTriggers.AddItem(new class'X2AbilityTrigger_EndOfMove');

	// Target Conditions
	//
	Template.AbilityTargetConditions.AddItem(default.LivingHostileTargetProperty);
	Template.AbilityTargetConditions.AddItem(default.MeleeVisibilityCondition);

	// Shooter Conditions
	//
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	SkipExclusions.AddItem(class'X2StatusEffects'.default.BurningName);
	Template.AddShooterEffectExclusions(SkipExclusions);

	// Damage Effect
	//
	WeaponDamageEffect = new class'X2Effect_ApplyWeaponDamage';
	Template.AddTargetEffect(WeaponDamageEffect);
	WeaponDamageEffect.EffectDamageValue.Rupture = 1;

	Template.bAllowBonusWeaponEffects = true;
	Template.bSkipMoveStop = true;
	
	// Voice events
	//
	Template.SourceMissSpeech = 'SwordMiss';

	Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.MeleeLostSpawnIncreasePerUse;
	Template.bFrameEvenWhenUnitIsHidden = true;

	return Template;
}

// Easy Handling: convert outgoing grazes into normal successful hits.
static function X2AbilityTemplate EasyHandling()
{
    local X2AbilityTemplate Template;
    local X2Effect_ChangeHitResultForAttacker Effect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'EasyHandling');

    Template.IconImage = "img:///KetarosPkg_Abilities.UIPerk_pistol";
    Template.AbilitySourceName = 'eAbilitySource_Perk';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.bIsPassive = true;
    Template.bUniqueSource = true;
    Template.bCrossClassEligible = false;

    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);

    Effect = new class'X2Effect_ChangeHitResultForAttacker';
    Effect.EffectName = 'ABBA_EasyHandling';
    Effect.ChangeHitResults[eHit_Graze] = eHit_Success;
    Effect.BuildPersistentEffect(1, true, false);
	Effect.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.LocHelpText, Template.IconImage, true,, Template.AbilitySourceName);
    Template.AddTargetEffect(Effect);

    Template.DefaultSourceItemSlot = eInvSlot_Pistol;

    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    return Template;
}

static function X2AbilityTemplate AddABBSprayAbility()
{
    local X2AbilityTemplate             Template;
    local X2AbilityCost_ActionPoints    ActionPointCost;
    local X2AbilityCost_Ammo            AmmoCost;

    Template = class'X2Ability_WeaponCommon'.static.Add_StandardShot('ABBSpray', false, false, true);
    Template.IconImage = "img:///BetterIcons.Perks.Spray";
    Template.AbilitySourceName = 'eAbilitySource_Item';
	Template.bDisplayInUITacticalText = true;
    Template.AbilityCosts.Length = 0;

    ActionPointCost = new class'X2AbilityCost_ActionPoints';
    ActionPointCost.iNumPoints = 1;
    ActionPointCost.bConsumeAllPoints = false;
    Template.AbilityCosts.AddItem(ActionPointCost);

    AmmoCost = new class'X2AbilityCost_Ammo';
    AmmoCost.iAmmo = 1;
    Template.AbilityCosts.AddItem(AmmoCost);

    Template.AdditionalAbilities.AddItem('ABBSprayAim');

    return Template;
}

static function X2AbilityTemplate AddABBTriggerHappyBonus()
{
    local X2AbilityTemplate     Template;
    local X2Effect_ABBSprayAim  Effect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBSprayAim');

    Template.IconImage = "img:///BetterIcons.Perks.Spray";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.bIsPassive = true;
    Template.bUniqueSource = true;

    Template.bCrossClassEligible = false;

    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);

    Effect = new class'X2Effect_ABBSprayAim';
    Effect.EffectName = 'ABBSprayAim';
    Effect.AimModifier = default.ABBSpray_AimModifier; // Negative config value for penalty
    Effect.AbilitiesToAffect.AddItem('ABBSpray');
    Effect.AbilitiesRemovePenalty.AddItem('ABBTriggerHappy');
    Effect.BuildPersistentEffect(1, true, false);
    Effect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName, Template.GetMyHelpText(), Template.IconImage,,, Template.AbilitySourceName);
    Template.AddTargetEffect(Effect);

    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    return Template;
}

static function X2AbilityTemplate AddABBTriggerHappy()
{
    local X2AbilityTemplate     Template;
    local X2Effect_ABBSprayAim  Effect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBTriggerHappy');

    Template.IconImage = "img:///BetterIcons.Perks.Spray";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.bIsPassive = true;
    Template.bUniqueSource = true;

    Template.bCrossClassEligible = false;

    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(new class'X2AbilityTrigger_Placeholder');

    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    return Template;
}

static function X2AbilityTemplate AddABBBothBarrels()
{
	local X2AbilityTemplate                 Template;	
	local X2AbilityCost_Ammo                AmmoCost;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Effect_ApplyWeaponDamage        WeaponDamageEffect;
	local array<name>                       SkipExclusions;
	local X2Effect_Knockback				KnockbackEffect;
	local X2AbilityTarget_Single            SingleTarget;

	// Macro to do localisation and stuffs
	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBBothBarrels');

	// Icon Properties
	//Template.bDontDisplayInAbilitySummary = true;
	Template.IconImage = "img:///UILibrary_LWOTC.LW_AbilityBothBarrels";
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.STANDARD_PISTOL_SHOT_PRIORITY;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.DisplayTargetHitChance = true;
	Template.AbilitySourceName = 'eAbilitySource_Perk';                                       // color of the icon
	Template.bHideOnClassUnlock = true;
	Template.bDisplayInUITooltip = false;
	Template.bDisplayInUITacticalText = true;

	// Activated by a button press; additionally, tells the AI this is an activatable
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	// *** VALIDITY CHECKS *** //
	SkipExclusions.AddItem(class'X2AbilityTemplateManager'.default.DisorientedName);
	Template.AddShooterEffectExclusions(SkipExclusions);

	// Targeting Details
	// Can only shoot visible enemies
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);
	// Can't target dead; Can't target friendlies
	Template.AbilityTargetConditions.AddItem(default.LivingHostileTargetProperty);
	// Can't shoot while dead
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	// Only at single targets that are in range.
	SingleTarget = new class'X2AbilityTarget_Single';
	SingleTarget.OnlyIncludeTargetsInsideWeaponRange = true;
	SingleTarget.bAllowDestructibleObjects=true;
	SingleTarget.bShowAOE = true;
	Template.AbilityTargetStyle = SingleTarget;

	// Action Point
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = true;
	ActionPointCost.DoNotConsumeAllSoldierAbilities.AddItem('Hipfire_LW');

	Template.AbilityCosts.AddItem(ActionPointCost);	

	// Ammo
	AmmoCost = new class'X2AbilityCost_Ammo';	
	AmmoCost.iAmmo = 2;
	Template.AbilityCosts.AddItem(AmmoCost);
	Template.bAllowAmmoEffects = true; // 	

	// Weapon Upgrade Compatibility
	Template.bAllowFreeFireWeaponUpgrade = true;                                            // Flag that permits action to become 'free action' via 'Hair Trigger' or similar upgrade / effects

	// Damage Effect
	WeaponDamageEffect = new class'X2Effect_DoubleDamage';
	Template.AddTargetEffect(WeaponDamageEffect);

	// Hit Calculation (Different weapons now have different calculations for range)
	Template.AbilityToHitCalc = default.SimpleStandardAim;
	Template.AbilityToHitOwnerOnMissCalc = default.SimpleStandardAim;
		
	// Targeting Method
	Template.TargetingMethod = class'X2TargetingMethod_OverTheShoulder';
	Template.bUsesFiringCamera = true;
	Template.CinescriptCameraType = "StandardGunFiring";

	// MAKE IT LIVE!
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;	
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	KnockbackEffect = new class'X2Effect_Knockback';
	KnockbackEffect.KnockbackDistance = 5;
	Template.AddTargetEffect(KnockbackEffect);

	Template.bUseAmmoAsChargesForHUD = true;
	
	Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;

	return Template;	
}

static function X2AbilityTemplate AddABBAntiMaterialCover()
{
    local X2AbilityTemplate Template;
    local X2Effect_ABBAntiMaterialCover CoverEffect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBAntiMaterialCover');
    Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_snipershot";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.bIsPassive = true;
    Template.Hostility = eHostility_Neutral;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    CoverEffect = new class'X2Effect_ABBAntiMaterialCover';
    CoverEffect.BuildPersistentEffect(1, true);
    CoverEffect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName,
    Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
    Template.AddTargetEffect(CoverEffect);

    return Template;
}

static function X2AbilityTemplate AddABBPistolDogpile()
{
    local X2AbilityTemplate Template;
    local X2AbilityToHitCalc_StandardAim ToHitCalc;
    local X2AbilityTrigger_EventListener Trigger;
    local X2AbilityCost_Ammo AmmoCost;
    local X2Condition_Visibility VisibilityCondition;
    local X2Condition_UnitProperty ShooterCondition;
    local X2Condition_UnitEffects SuppressedCondition;
    local X2Condition_UnitValue ValueCondition;
    local X2Effect_IncrementUnitValue IncrementEffect;

    Template = class'X2Ability_WeaponCommon'.static.Add_PistolStandardShot('ABBPistolDogpile');
    Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_returnfire";
    Template.AlternateFriendlyNameFn = none;
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.bDisplayInUITooltip = true;
    Template.bDisplayInUITacticalText = true;
    Template.bDontDisplayInAbilitySummary = false;
    Template.bShowActivation = true;
    Template.bUniqueSource = true;
    Template.bAllowFreeFireWeaponUpgrade = false;
    Template.BuildInterruptGameStateFn = none;

    ToHitCalc = new class'X2AbilityToHitCalc_StandardAim';
    ToHitCalc.bReactionFire = true;
    Template.AbilityToHitCalc = ToHitCalc;

    Template.AbilityCosts.Length = 0;
    AmmoCost = new class'X2AbilityCost_Ammo';
    AmmoCost.iAmmo = 1;
    Template.AbilityCosts.AddItem(AmmoCost);

    Template.AbilityTriggers.Length = 0;
    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'AbilityActivated';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_None;
    Trigger.ListenerData.Priority = 20;
    Trigger.ListenerData.EventFn = ABBPistolDogpileListener;
    Template.AbilityTriggers.AddItem(Trigger);

    VisibilityCondition = new class'X2Condition_Visibility';
    VisibilityCondition.bRequireGameplayVisible = true;
    VisibilityCondition.bAllowSquadsight = false;
    Template.AbilityTargetConditions.AddItem(VisibilityCondition);

    ShooterCondition = new class'X2Condition_UnitProperty';
    ShooterCondition.ExcludeConcealed = true;
    Template.AbilityShooterConditions.AddItem(ShooterCondition);

    SuppressedCondition = new class'X2Condition_UnitEffects';
    SuppressedCondition.AddExcludeEffect(class'X2Effect_Suppression'.default.EffectName, 'AA_UnitIsSuppressed');
    SuppressedCondition.AddExcludeEffect('AreaSuppression', 'AA_UnitIsSuppressed');
    Template.AbilityShooterConditions.AddItem(SuppressedCondition);

    ValueCondition = new class'X2Condition_UnitValue';
    ValueCondition.AddCheckValue('ABBA_PISTOL_DOGPILE_USED', 1, eCheck_LessThan);
    Template.AbilityShooterConditions.AddItem(ValueCondition);

    IncrementEffect = new class'X2Effect_IncrementUnitValue';
    IncrementEffect.UnitName = 'ABBA_PISTOL_DOGPILE_USED';
    IncrementEffect.NewValueToSet = 1;
    IncrementEffect.CleanupType = eCleanup_BeginTurn;
    IncrementEffect.SetupEffectOnShotContextResult(true, true);
    Template.AddShooterEffect(IncrementEffect);

    return Template;
}

static function EventListenerReturn ABBPistolDogpileListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
    local XComGameStateHistory History;
    local XComGameStateContext_Ability AbilityContext;
    local XComGameState_Ability DogpileAbilityState, AttackingAbilityState;
    local XComGameState_Unit CoveringUnit, AttackingUnit, TargetUnit;
    local XComGameState_Item AttackingWeapon;
    local X2AbilityTemplate AttackingAbilityTemplate;
    local X2AbilityToHitCalc_StandardAim AttackingToHitCalc;

    DogpileAbilityState = XComGameState_Ability(CallbackData);
    AbilityContext = XComGameStateContext_Ability(GameState.GetContext());
    if (DogpileAbilityState == none || AbilityContext == none
        || AbilityContext.InterruptionStatus == eInterruptionStatus_Interrupt
        || AbilityContext.InputContext.AbilityTemplateName == 'ABBPistolDogpile')
    {
        return ELR_NoInterrupt;
    }

    History = `XCOMHISTORY;
    CoveringUnit = XComGameState_Unit(History.GetGameStateForObjectID(DogpileAbilityState.OwnerStateObject.ObjectID));
    AttackingUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.SourceObject.ObjectID));
    TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));

    if (CoveringUnit == none || AttackingUnit == none || TargetUnit == none || !TargetUnit.IsAlive() || TargetUnit.IsInStasis()
        || AttackingUnit.ObjectID == CoveringUnit.ObjectID || !AttackingUnit.IsFriendlyUnit(CoveringUnit)
        || !AttackingUnit.IsEnemyUnit(TargetUnit) || CoveringUnit.TileDistanceBetween(TargetUnit) > default.ABBA_PISTOL_DOGPILE_RANGE)
    {
        return ELR_NoInterrupt;
    }

    AttackingAbilityState = XComGameState_Ability(History.GetGameStateForObjectID(AbilityContext.InputContext.AbilityRef.ObjectID));
    if (AttackingAbilityState == none)
    {
        return ELR_NoInterrupt;
    }

    AttackingAbilityTemplate = AttackingAbilityState.GetMyTemplate();
    AttackingToHitCalc = X2AbilityToHitCalc_StandardAim(AttackingAbilityTemplate.AbilityToHitCalc);
    AttackingWeapon = XComGameState_Item(History.GetGameStateForObjectID(AbilityContext.InputContext.ItemObject.ObjectID));
    if (AttackingToHitCalc == none || AttackingToHitCalc.bMeleeAttack || AttackingToHitCalc.bReactionFire
        || AttackingWeapon == none || X2WeaponTemplate(AttackingWeapon.GetMyTemplate()) == none
        || AttackingAbilityTemplate.Hostility != eHostility_Offensive
        || !AttackingAbilityTemplate.TargetEffectsDealDamage(AttackingWeapon, AttackingAbilityState))
    {
        return ELR_NoInterrupt;
    }

    if (DogpileAbilityState.CanActivateAbilityForObserverEvent(TargetUnit, CoveringUnit) == 'AA_Success')
    {
        DogpileAbilityState.AbilityTriggerAgainstSingleTarget(TargetUnit.GetReference(), false, GameState.HistoryIndex);
    }

    return ELR_NoInterrupt;
}

static function X2AbilityTemplate AddABBLunarEclipse()
{
    local X2AbilityTemplate Template;
    local X2Effect_ABBLunarEclipse DamageEffect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBLunarEclipse');
    Template.IconImage = "img:///UILibrary_SODragoon.UIPerk_overkill";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.bIsPassive = true;
    Template.bDisplayInUITacticalText = true;
    Template.bDisplayInUITooltip = true;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    DamageEffect = new class'X2Effect_ABBLunarEclipse';
    DamageEffect.BuildPersistentEffect(1, true, false);
    DamageEffect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName,
        Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
    Template.AddTargetEffect(DamageEffect);

    return Template;
}

static function X2AbilityTemplate AddABBSolarEclipse()
{
    local X2AbilityTemplate Template;
    local X2Effect_ABBSolarEclipse DamageEffect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBSolarEclipse');
    Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mark";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.bIsPassive = true;
    Template.bDisplayInUITacticalText = true;
    Template.bDisplayInUITooltip = true;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    DamageEffect = new class'X2Effect_ABBSolarEclipse';
    DamageEffect.BuildPersistentEffect(1, true, false);
    DamageEffect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName,
        Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
    Template.AddTargetEffect(DamageEffect);

    return Template;
}

static function X2AbilityTemplate AddABBTraitorsBrand()
{
    local X2AbilityTemplate Template;
    local X2AbilityTrigger_EventListener Trigger;
    local X2Effect_ToHitModifier ToHitModifier;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBTraitorsBrand');
    Template.IconImage = "img:///UILibrary_XPerkIconPack.UIPerk_knife_crit";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.bDisplayInUITacticalText = true;
    Template.bDisplayInUITooltip = true;
    Template.Hostility = eHostility_Neutral;
    Template.AbilityTargetStyle = default.SimpleSingleTarget;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetConditions.AddItem(default.LivingHostileUnitOnlyProperty);
    Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'UnitTakeEffectDamage';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_None;
    Trigger.ListenerData.EventFn = ABBTraitorsBrandListener;
    Template.AbilityTriggers.AddItem(Trigger);

    ToHitModifier = new class'X2Effect_ToHitModifier';
    ToHitModifier.EffectName = 'ABBTraitorsBrand';
    ToHitModifier.BuildPersistentEffect(1, false, true, true, eGameRule_PlayerTurnBegin);
    ToHitModifier.bUseSourcePlayerState = true;
    ToHitModifier.bRemoveWhenTargetDies = true;
    ToHitModifier.DuplicateResponse = eDupe_Ignore;
    ToHitModifier.bApplyAsTarget = true;
    ToHitModifier.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName,
        Template.LocLongDescription, Template.IconImage);
    ToHitModifier.AddEffectHitModifier(eHit_Crit, 50, Template.LocFriendlyName);
    Template.AddTargetEffect(ToHitModifier);

    return Template;
}

static function EventListenerReturn ABBTraitorsBrandListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
    local XComGameStateHistory History;
    local XComGameStateContext_Ability AbilityContext;
    local XComGameState_Ability AbilityState;
    local XComGameState_Unit TargetUnit, CurrentTargetUnit;
    local DamageResult DamageResultEntry;

    AbilityState = XComGameState_Ability(CallbackData);
    AbilityContext = XComGameStateContext_Ability(GameState.GetContext());
    TargetUnit = XComGameState_Unit(EventSource);

    if (AbilityState == none || AbilityContext == none || TargetUnit == none
        || AbilityState.SourceWeapon.ObjectID == 0
        || AbilityContext.InputContext.SourceObject != AbilityState.OwnerStateObject
        || AbilityContext.InputContext.ItemObject != AbilityState.SourceWeapon)
    {
        return ELR_NoInterrupt;
    }

    // Check the current target, since an earlier damage callback may have branded it.
    History = `XCOMHISTORY;
    CurrentTargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetUnit.ObjectID));
    if (CurrentTargetUnit == none || !CurrentTargetUnit.IsAlive()
        || CurrentTargetUnit.IsUnitAffectedByEffectName('ABBTraitorsBrand'))
    {
        return ELR_NoInterrupt;
    }

    foreach TargetUnit.DamageResults(DamageResultEntry)
    {
        if (DamageResultEntry.Context != AbilityContext
            || DamageResultEntry.SourceEffect.ItemStateObjectRef != AbilityState.SourceWeapon
            || DamageResultEntry.DamageAmount + DamageResultEntry.ShieldHP <= 0
            || X2Effect_ApplyWeaponDamage(class'X2Effect'.static.GetX2Effect(DamageResultEntry.SourceEffect.EffectRef)) == none)
        {
            continue;
        }

        if (AbilityState.CanActivateAbilityForObserverEvent(CurrentTargetUnit) == 'AA_Success')
        {
            AbilityState.AbilityTriggerAgainstSingleTarget(CurrentTargetUnit.GetReference(), false, GameState.HistoryIndex);
        }
        break;
    }

    return ELR_NoInterrupt;
}

static function X2AbilityTemplate AddABBSMGAmbush()
{
    local X2AbilityTemplate Template;
    local X2Effect_ABBSMGAmbush DamageEffect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBSMGAmbush');
    Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_Stealth";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.bIsPassive = true;
    Template.bDisplayInUITacticalText = true;
    Template.bDisplayInUITooltip = true;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;

    DamageEffect = new class'X2Effect_ABBSMGAmbush';
    DamageEffect.BuildPersistentEffect(1, true, false);
    DamageEffect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
    Template.AddTargetEffect(DamageEffect);

    return Template;
}

static function X2AbilityTemplate AddABBMarauder()
{
    local X2AbilityTemplate Template;

    Template = PurePassive('ABBMarauder',"img:///UILibrary_PerkIcons.UIPerk_standard", false, 'eAbilitySource_Item', false);
    Template.bDisplayInUITacticalText = true;

    return Template;
}

static function X2AbilityTemplate AddABBPistolAvenger()
{
    local X2AbilityTemplate Template;

    Template = PurePassive('ABBPistolAvenger', "img:///UILibrary_XPerkIconPack.UIPerk_pistol_circle", false, 'eAbilitySource_Item', false);
    Template.bDisplayInUITacticalText = true;
    Template.AdditionalAbilities.AddItem('ABBPistolAvenger_Attack');

    return Template;
}

static private function X2AbilityTemplate AddABBPistolAvengerAttack()
{
    local X2AbilityTemplate                 Template;
    local X2AbilityTrigger_EventListener    Trigger;
    local X2AbilityCost_Ammo                AmmoCost;
    local X2AbilityToHitCalc_StandardAim    ToHitCalc;
    local X2AbilityTarget_Single            SingleTarget;
    local X2Effect_Persistent               KillZoneEffect;
    local X2Condition_UnitEffectsWithAbilitySource  KillZoneCondition;
    local X2Condition_UnitValue             ValueCondition;
    local X2Effect_IncrementUnitValue       UnitValueEffect;
    local X2Condition_Visibility            TargetVisibilityCondition;
    local X2Condition_UnitProperty          ShooterCondition;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBPistolAvenger_Attack');

    Template.AbilitySourceName = 'eAbilitySource_Perk';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.IconImage = "img:///UILibrary_XPerkIconPack.UIPerk_pistol_circle";
    Template.bDisplayInUITacticalText = false;
    Template.bDisplayInUITooltip = false;
    Template.bDontDisplayInAbilitySummary = true;
    Template.bHideOnClassUnlock = true;

    SingleTarget = new class'X2AbilityTarget_Single';
    SingleTarget.OnlyIncludeTargetsInsideWeaponRange = true;
    Template.AbilityTargetStyle = SingleTarget;

    ToHitCalc = new class'X2AbilityToHitCalc_StandardAim';
    ToHitCalc.bReactionFire = true;
    ToHitCalc.bIgnoreCoverBonus = true;
    Template.AbilityToHitCalc = ToHitCalc;

    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'AbilityActivated';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_None;
    Trigger.ListenerData.EventFn = ABBPistolAvengerListener;
    Template.AbilityTriggers.AddItem(Trigger);

    Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
    ShooterCondition = new class'X2Condition_UnitProperty';
    ShooterCondition.ExcludeConcealed = true;
    Template.AbilityShooterConditions.AddItem(ShooterCondition);
    Template.AddShooterEffectExclusions();

    AmmoCost = new class'X2AbilityCost_Ammo';
    AmmoCost.iAmmo = 1;
    Template.AbilityCosts.AddItem(AmmoCost);

    Template.AbilityTargetConditions.AddItem(default.LivingHostileTargetProperty);

    TargetVisibilityCondition = new class'X2Condition_Visibility';
    TargetVisibilityCondition.bRequireGameplayVisible = true;
    TargetVisibilityCondition.bAllowSquadsight = true;
    Template.AbilityTargetConditions.AddItem(TargetVisibilityCondition);
    // Template.AbilityTargetConditions.AddItem(class'X2Ability_DefaultAbilitySet'.static.OverwatchTargetEffectsCondition());

    //  Do not shoot targets that were already hit by this unit this turn with this ability
    KillZoneCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
    KillZoneCondition.AddExcludeEffect('ABBPistolAvenger_MarkTarget', 'AA_UnitIsImmune');
    Template.AbilityTargetConditions.AddItem(KillZoneCondition);
    
    //  Mark the target as shot by this unit so it cannot be shot again this turn
    KillZoneEffect = new class'X2Effect_Persistent';
    KillZoneEffect.EffectName = 'ABBPistolAvenger_MarkTarget';
    KillZoneEffect.BuildPersistentEffect(1, false, false, false, eGameRule_PlayerTurnBegin);
    KillZoneEffect.SetupEffectOnShotContextResult(true, true); //  mark them regardless of whether the shot hit or missed
    Template.AddTargetEffect(KillZoneEffect);

    ValueCondition = new class'X2Condition_UnitValue';
    ValueCondition.AddCheckValue('ABBPistolAvenger_Counter', 1, eCheck_LessThan);
    Template.AbilityShooterConditions.AddItem(ValueCondition);

    UnitValueEffect = new class'X2Effect_IncrementUnitValue';
    UnitValueEffect.UnitName = 'ABBPistolAvenger_Counter';
    UnitValueEffect.NewValueToSet = 1;
    UnitValueEffect.CleanupType = eCleanup_BeginTurn;
    UnitValueEffect.bApplyOnMiss = true;
	UnitValueEffect.bCanBeRedirected = false;
    Template.AddShooterEffect(UnitValueEffect);

    Template.AddTargetEffect(class'X2Ability_GrenadierAbilitySet'.static.HoloTargetEffect());
    Template.AddTargetEffect(class'X2Ability_GrenadierAbilitySet'.static.ShredderDamageEffect());
    Template.AddTargetEffect(default.WeaponUpgradeMissDamage);
    
    Template.bAllowAmmoEffects = true;
    Template.bAllowBonusWeaponEffects = true;
    Template.bAllowFreeFireWeaponUpgrade = true;

    Template.Hostility = eHostility_Offensive;
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

    Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
    Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
    Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;

    Template.bShowActivation = true;
    Template.bFrameEvenWhenUnitIsHidden = true;

    return Template;
}

static function EventListenerReturn ABBPistolAvengerListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
    local XComGameStateHistory History;
    local XComGameStateContext_Ability AbilityContext;
    local XComGameState_Ability AbilityState, AttackingAbilityState;
    local XComGameState_Unit CoveringUnit, AttackingUnit;
    local StateObjectReference TargetRef;
    local bool bAttackedAlly;

    AbilityState = XComGameState_Ability(CallbackData);
    AttackingAbilityState = XComGameState_Ability(EventData);
    AttackingUnit = XComGameState_Unit(EventSource);
    AbilityContext = XComGameStateContext_Ability(GameState.GetContext());

    if (AbilityState == none || AttackingAbilityState == none || AttackingUnit == none || AbilityContext == none
        || AbilityContext.InterruptionStatus == eInterruptionStatus_Interrupt
        || AttackingAbilityState.GetMyTemplate().Hostility != eHostility_Offensive)
    {
        return ELR_NoInterrupt;
    }

    History = `XCOMHISTORY;
    CoveringUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
    if (CoveringUnit == none || !CoveringUnit.IsEnemyUnit(AttackingUnit) || `TACTICALRULES.GetUnitActionTeam() == CoveringUnit.GetTeam())
    {
        return ELR_NoInterrupt;
    }

    bAttackedAlly = ABBPistolAvengerTargetIsAlly(AbilityContext.InputContext.PrimaryTarget, CoveringUnit);
    if (!bAttackedAlly)
    {
        foreach AbilityContext.InputContext.MultiTargets(TargetRef)
        {
            if (ABBPistolAvengerTargetIsAlly(TargetRef, CoveringUnit))
            {
                bAttackedAlly = true;
                break;
            }
        }
    }

    if (bAttackedAlly && AbilityState.CanActivateAbilityForObserverEvent(AttackingUnit, CoveringUnit) == 'AA_Success')
    {
        AbilityState.AbilityTriggerAgainstSingleTarget(AttackingUnit.GetReference(), false, GameState.HistoryIndex);
    }

    return ELR_NoInterrupt;
}

static function bool ABBPistolAvengerTargetIsAlly(StateObjectReference TargetRef, XComGameState_Unit CoveringUnit)
{
    local XComGameState_Unit TargetUnit;

    if (TargetRef.ObjectID == 0 || TargetRef.ObjectID == CoveringUnit.ObjectID)
    {
        return false;
    }

    TargetUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(TargetRef.ObjectID));
    return TargetUnit != none && CoveringUnit.IsFriendlyUnit(TargetUnit);
}


static function X2AbilityTemplate AddABBPistolReturnFire()
{
    local X2AbilityTemplate Template;
    local X2Effect_ReturnFire FireEffect;

    Template = class'X2Ability_SharpshooterAbilitySet'.static.ReturnFire('ABBPistolReturnFire');
    Template.bIsPassive = true;
    Template.bDisplayInUITacticalText = true;

    FireEffect = X2Effect_ReturnFire(Template.AbilityTargetEffects[0]);
    FireEffect.EffectName = 'ABBPistolReturnFire';
    FireEffect.AbilityToActivate = 'ABBPistolReturnFire_Attack';
    FireEffect.GrantActionPoint = 'ABBPistolReturnFire';
    Template.AdditionalAbilities.AddItem('ABBPistolReturnFire_Attack');

    return Template;
}

static function X2AbilityTemplate AddABBPistolReturnFireAttack()
{
    local X2AbilityTemplate Template;
    local X2Condition Condition;
    local X2Condition_Visibility VisibilityCondition;
    local X2AbilityCost Cost;
    local X2AbilityCost_ReserveActionPoints ReserveActionPointCost;

    Template = class'X2Ability_DefaultAbilitySet'.static.PistolReturnFire('ABBPistolReturnFire_Attack');
    Template.bDisplayInUITacticalText = false;

    // Return Fire activates this shot directly. Leave movement to Pistol Overwatch.
    Template.AbilityTriggers.Length = 0;
    Template.AbilityTriggers.AddItem(new class'X2AbilityTrigger_Placeholder');

    foreach Template.AbilityCosts(Cost)
    {
        ReserveActionPointCost = X2AbilityCost_ReserveActionPoints(Cost);
        if (ReserveActionPointCost != none)
        {
            ReserveActionPointCost.AllowedTypes.Length = 0;
            ReserveActionPointCost.AllowedTypes.AddItem('ABBPistolReturnFire');
            break;
        }
    }

    // Preserve Highlander's step-out fix, which checks the original shot ID.
    foreach Template.AbilityTargetConditions(Condition)
    {
        VisibilityCondition = X2Condition_Visibility(Condition);
        if (VisibilityCondition != none)
        {
            VisibilityCondition.bDisablePeeksOnMovement = false;
            break;
        }
    }

    return Template;
}

static function X2AbilityTemplate AddABBAssassin()
{
    local X2AbilityTemplate Template;

    Template = PurePassive('ABBAssassin', "img:///UILibrary_PerkIcons.UIPerk_Stealth", false, 'eAbilitySource_Item', false);
    Template.bDisplayInUITacticalText = true;
    Template.AdditionalAbilities.AddItem('ABBAssassinTrigger');

    return Template;
}

static function X2AbilityTemplate AddABBAssassinTrigger()
{
    local X2AbilityTemplate Template;
    local X2AbilityTrigger_EventListener Trigger;
    local X2Effect_RangerStealth StealthEffect;
    local X2Condition_UnitValue ValueCondition;
    local X2Effect_IncrementUnitValue IncrementEffect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBAssassinTrigger');
    Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_Stealth";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.bDisplayInUITacticalText = false;
    Template.bDisplayInUITooltip = false;
    Template.bDontDisplayInAbilitySummary = true;
    Template.Hostility = eHostility_Neutral;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.bSkipFireAction = true;
    Template.bShowActivation = true;
    Template.ActivationSpeech = 'ActivateConcealment';
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'AbilityActivated';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_Unit;
    Trigger.ListenerData.Priority = 0;
    Trigger.ListenerData.EventFn = ABBAssassinListener;
    Template.AbilityTriggers.AddItem(Trigger);

    Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
    Template.AbilityShooterConditions.AddItem(new class'X2Condition_Stealth');

    ValueCondition = new class'X2Condition_UnitValue';
    ValueCondition.AddCheckValue('ABBAssassin_Activations', 1, eCheck_LessThan);
    Template.AbilityShooterConditions.AddItem(ValueCondition);

    StealthEffect = new class'X2Effect_RangerStealth';
    StealthEffect.BuildPersistentEffect(1, true, true, false, eGameRule_PlayerTurnEnd);
    StealthEffect.bRemoveWhenTargetConcealmentBroken = true;
    Template.AddTargetEffect(StealthEffect);
    Template.AddTargetEffect(class'X2Effect_Spotted'.static.CreateUnspottedEffect());

    IncrementEffect = new class'X2Effect_IncrementUnitValue';
    IncrementEffect.UnitName = 'ABBAssassin_Activations';
    IncrementEffect.NewValueToSet = 1;
    IncrementEffect.CleanupType = eCleanup_BeginTurn;
    Template.AddTargetEffect(IncrementEffect);

    return Template;
}

static function EventListenerReturn ABBAssassinListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
    local XComGameStateContext_Ability AbilityContext;
    local XComGameState_Ability AbilityState, AttackingAbilityState;
    local XComGameState_Unit AttackingUnit;
    local XComGameState_Item PrimaryWeapon;
    local StateObjectReference TargetRef;
    local bool bKilledTarget;

    AbilityState = XComGameState_Ability(CallbackData);
    AttackingAbilityState = XComGameState_Ability(EventData);
    AbilityContext = XComGameStateContext_Ability(GameState.GetContext());

    if (AbilityState == none || AttackingAbilityState == none || AbilityContext == none
        || AbilityContext.InterruptionStatus == eInterruptionStatus_Interrupt
        || AttackingAbilityState.GetMyTemplate().Hostility != eHostility_Offensive
        || AbilityState.SourceWeapon.ObjectID == 0
        || AttackingAbilityState.SourceWeapon != AbilityState.SourceWeapon
        || AbilityContext.InputContext.SourceObject != AbilityState.OwnerStateObject)
    {
        return ELR_NoInterrupt;
    }

    AttackingUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
    if (AttackingUnit == none)
    {
        return ELR_NoInterrupt;
    }

    PrimaryWeapon = AttackingUnit.GetItemInSlot(eInvSlot_PrimaryWeapon);
    if (PrimaryWeapon == none || PrimaryWeapon.ObjectID != AbilityState.SourceWeapon.ObjectID
        || AbilityState.CanActivateAbilityForObserverEvent(AttackingUnit, AttackingUnit) != 'AA_Success')
    {
        return ELR_NoInterrupt;
    }

    bKilledTarget = ABBAssassinKilledTarget(GameState, AbilityContext.InputContext.PrimaryTarget, AttackingUnit, AttackingAbilityState);
    if (!bKilledTarget)
    {
        foreach AbilityContext.InputContext.MultiTargets(TargetRef)
        {
            if (ABBAssassinKilledTarget(GameState, TargetRef, AttackingUnit, AttackingAbilityState))
            {
                bKilledTarget = true;
                break;
            }
        }
    }

    if (bKilledTarget)
    {
        AbilityState.AbilityTriggerAgainstSingleTarget(AttackingUnit.GetReference(), false, GameState.HistoryIndex);
    }

    return ELR_NoInterrupt;
}

static function bool ABBAssassinKilledTarget(XComGameState GameState, StateObjectReference TargetRef, XComGameState_Unit AttackingUnit, XComGameState_Ability AttackingAbilityState)
{
    local XComGameState_Unit TargetUnit;
    local DamageResult DamageResultEntry;

    if (TargetRef.ObjectID == 0)
    {
        return false;
    }

    TargetUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(TargetRef.ObjectID));
    if (TargetUnit == none || !TargetUnit.IsDead() || !AttackingUnit.IsEnemyUnit(TargetUnit))
    {
        return false;
    }

    foreach TargetUnit.DamageResults(DamageResultEntry)
    {
        if (DamageResultEntry.Context == GameState.GetContext()
            && DamageResultEntry.SourceEffect.SourceStateObjectRef.ObjectID == AttackingUnit.ObjectID
            && DamageResultEntry.SourceEffect.ItemStateObjectRef == AttackingAbilityState.SourceWeapon
            && X2Effect_ApplyWeaponDamage(class'X2Effect'.static.GetX2Effect(DamageResultEntry.SourceEffect.EffectRef)) != none)
        {
            return true;
        }
    }

    return false;
}