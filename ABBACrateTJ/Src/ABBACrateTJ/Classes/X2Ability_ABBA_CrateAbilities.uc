class X2Ability_ABBA_CrateAbilities extends X2Ability config(ABBA_Ability_Options);

var config int ABBBreachCooldown;
var config int ABBBreachAmmoCost;
var config int ABBBreachHitModifier;

var config int ABBAcidBlobCV_CHARGES;
var config int ABBAcidBlobMG_CHARGES;
var config int ABBAcidBlobBM_CHARGES;
var config int ABBAcidBlobCV_COOLDOWN;
var config int ABBAcidBlobMG_COOLDOWN;
var config int ABBAcidBlobBM_COOLDOWN;

var config bool bPsiInducerFreeAction;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;
	
	Templates.AddItem(AddABBReposition());
	
	Templates.AddItem(AddABBBreach());

	Templates.AddItem(AddABBSureShotAbility());
	
	Templates.AddItem(CreateABBReadyForAnythingAbility());
	Templates.AddItem(AddABBCannonCloseCombatSpecialist());
    Templates.AddItem(AddFullReloadCannon_Crate());
    Templates.AddItem(AddSingleReload_Crate());
    Templates.AddItem(AddFullReload_Crate());
	
	Templates.AddItem(CreateABBAcidBlobCVAbility());
	Templates.AddItem(CreateABBAcidBlobMGAbility());
	Templates.AddItem(CreateABBAcidBlobBMAbility());
	
	Templates.AddItem(ABBActivatePsiInducer());
	Templates.AddItem(ABBPsiInducerTrigger());

	return Templates;
}

static function X2AbilityTemplate AddABBReposition()
{
    local X2AbilityTemplate Template;
    local X2AbilityTrigger_EventListener Trigger;
    local X2Effect_GrantActionPoints ActionPointEffect;
    local X2Condition_UnitValue ValueCondition;
    local X2Effect_IncrementUnitValue IncrementEffect;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBReposition');
    Template.IconImage = "img:///BetterIcons.Perks.StrafingShot";
    Template.AbilitySourceName = 'eAbilitySource_Item';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.bDisplayInUITacticalText = true;
    Template.bDisplayInUITooltip = true;
    Template.Hostility = eHostility_Neutral;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
    Template.bSkipFireAction = true;
    Template.bShowActivation = true;
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'AbilityActivated';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_Unit;
    Trigger.ListenerData.EventFn = ABBRepositionListener;
    Template.AbilityTriggers.AddItem(Trigger);

    ValueCondition = new class'X2Condition_UnitValue';
    ValueCondition.AddCheckValue('ABBReposition_Activations', 1, eCheck_LessThan);
    Template.AbilityShooterConditions.AddItem(ValueCondition);

    ActionPointEffect = new class'X2Effect_GrantActionPoints';
    ActionPointEffect.NumActionPoints = 1;
    ActionPointEffect.PointType = class'X2CharacterTemplateManager'.default.MoveActionPoint;
    ActionPointEffect.bApplyOnlyWhenOut = false;
    Template.AddTargetEffect(ActionPointEffect);

    IncrementEffect = new class'X2Effect_IncrementUnitValue';
    IncrementEffect.UnitName = 'ABBReposition_Activations';
    IncrementEffect.NewValueToSet = 1;
    IncrementEffect.CleanupType = eCleanup_BeginTurn;
    Template.AddTargetEffect(IncrementEffect);

    return Template;
}

static function EventListenerReturn ABBRepositionListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
    local XComGameStateContext_Ability AbilityContext;
    local XComGameState_Ability AbilityState, AttackingAbilityState;
    local XComGameState_Unit AttackingUnit;
    local name AttackingAbilityName;

    AbilityState = XComGameState_Ability(CallbackData);
    AttackingAbilityState = XComGameState_Ability(EventData);
    AbilityContext = XComGameStateContext_Ability(GameState.GetContext());

    if (AbilityState == none || AttackingAbilityState == none || AbilityContext == none
        || AbilityContext.InterruptionStatus == eInterruptionStatus_Interrupt
        || AbilityState.SourceWeapon.ObjectID == 0
        || AttackingAbilityState.SourceWeapon != AbilityState.SourceWeapon
        || AbilityContext.InputContext.SourceObject != AbilityState.OwnerStateObject)
    {
        return ELR_NoInterrupt;
    }

    AttackingAbilityName = AttackingAbilityState.GetMyTemplateName();
    if (AttackingAbilityName != 'StandardShot' && AttackingAbilityName != 'StandardShot_NoEnd'
        && AttackingAbilityName != 'SniperStandardFire' && AttackingAbilityName != 'SnapShot')
    {
        return ELR_NoInterrupt;
    }

    AttackingUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
    if (AttackingUnit != none && `TACTICALRULES.GetUnitActionTeam() == AttackingUnit.GetTeam()
        && AbilityState.CanActivateAbilityForObserverEvent(AttackingUnit, AttackingUnit) == 'AA_Success')
    {
        AbilityState.AbilityTriggerAgainstSingleTarget(AttackingUnit.GetReference(), false, GameState.HistoryIndex);
    }

    return ELR_NoInterrupt;
}

//Breaching Round
static function X2AbilityTemplate AddABBBreach()
{
	local X2AbilityTemplate						Template;
	local X2AbilityCost_Ammo					AmmoCost;
	local X2Effect_ApplyDirectionalWorldDamage  WorldDamage;
	local X2AbilityCooldown						Cooldown;
	local X2Condition_UnitProperty              TargetCondition;
	local X2AbilityToHitCalc_StandardAim		ToHitCalc;
	local X2Effect_ApplyWeaponDamage			WeaponDamageEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBBreach');

	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SERGEANT_PRIORITY;
	Template.AbilitySourceName = 'eAbilitySource_Perk';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_demolition";
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
	Template.bLimitTargetIcons = true;

	Template.AbilityCosts.AddItem(default.WeaponActionTurnEnding);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.ABBBreachCooldown;
	Template.AbilityCooldown = Cooldown;

	AmmoCost = new class'X2AbilityCost_Ammo';
	AmmoCost.iAmmo = default.ABBBreachAmmoCost;
	Template.AbilityCosts.AddItem(AmmoCost);

	ToHitCalc = new class'X2AbilityToHitCalc_StandardAim';
	Template.AbilityToHitCalc = ToHitCalc;
	Template.AbilityToHitOwnerOnMissCalc = ToHitCalc;

	ToHitCalc = new class'X2AbilityToHitCalc_StandardAim';
	ToHitCalc.BuiltInHitMod = default.ABBBreachHitModifier;
	Template.AbilityToHitCalc = ToHitCalc;
	Template.AbilityToHitOwnerOnMissCalc = ToHitCalc;

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetCondition = new class'X2Condition_UnitProperty';
	TargetCondition.ExcludeAlive=false;
	TargetCondition.ExcludeDead=true;
	TargetCondition.ExcludeFriendlyToSource=true;
	TargetCondition.ExcludeHostileToSource=false;
	TargetCondition.TreatMindControlledSquadmateAsHostile=true;
	TargetCondition.ExcludeNoCover=true;
	TargetCondition.ExcludeNoCoverToSource=true;
	TargetCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(TargetCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	WorldDamage = new class'X2Effect_ApplyDirectionalWorldDamage';
	WorldDamage.bUseWeaponDamageType = true;
	WorldDamage.bUseWeaponEnvironmentalDamage = false;
	WorldDamage.EnvironmentalDamageAmount = 40;
	WorldDamage.bApplyOnHit = false;
	WorldDamage.bApplyOnMiss = true;
	WorldDamage.bApplyToWorldOnHit = false;
	WorldDamage.bApplyToWorldOnMiss = true;
	WorldDamage.bHitAdjacentDestructibles = true;
	WorldDamage.PlusNumZTiles = 1;
	WorldDamage.bHitTargetTile = true;
	Template.AddTargetEffect(WorldDamage);

	WeaponDamageEffect = new class'X2Effect_ApplyWeaponDamage';
	Template.AddTargetEffect(WeaponDamageEffect);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;
	Template.bFrameEvenWhenUnitIsHidden = true;

	return Template;
}

static function X2DataTemplate CreateABBReadyForAnythingAbility()
{
    local X2AbilityTemplate Template;
    local X2AbilityTrigger_EventListener Trigger;
    local X2AbilityCost_Ammo AmmoCost;
    local X2Condition_UnitEffects SuppressedCondition;
    local X2Condition_UnitValue ValueCondition;
    local X2Effect_IncrementUnitValue IncrementEffect;

    Template = class'X2Ability_DefaultAbilitySet'.static.AddOverwatchAbility('ABBReadyForAnything');
    Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_overwatch";
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.bDontDisplayInAbilitySummary = false;
    Template.bDisplayInUITacticalText = true;
    Template.bDisplayInUITooltip = true;
    Template.bShowActivation = true;
    Template.bSkipFireAction = true;

    Template.AbilityCosts.Length = 0;
    AmmoCost = new class'X2AbilityCost_Ammo';
    AmmoCost.iAmmo = 1;
    AmmoCost.bFreeCost = true;
    Template.AbilityCosts.AddItem(AmmoCost);

    Template.AbilityTriggers.Length = 0;
    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'AbilityActivated';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_Unit;
    Trigger.ListenerData.Priority = 30;
    Trigger.ListenerData.EventFn = ABBSmartOverwatchListener;
    Template.AbilityTriggers.AddItem(Trigger);

    SuppressedCondition = new class'X2Condition_UnitEffects';
    SuppressedCondition.AddExcludeEffect('AreaSuppression', 'AA_UnitIsSuppressed');
    Template.AbilityShooterConditions.AddItem(SuppressedCondition);

    ValueCondition = new class'X2Condition_UnitValue';
    ValueCondition.AddCheckValue('ABBSmartOverwatch_Activations', 1, eCheck_LessThan);
    Template.AbilityShooterConditions.AddItem(ValueCondition);

    // Stock Overwatch's first effect converts the normal actions into
    // reserve points. Smart Overwatch adds one reserve point instead.
    Template.AbilityTargetEffects[0] = new class'X2Effect_ABBSmartOverwatch';

    IncrementEffect = new class'X2Effect_IncrementUnitValue';
    IncrementEffect.UnitName = 'ABBSmartOverwatch_Activations';
    IncrementEffect.NewValueToSet = 1;
    IncrementEffect.CleanupType = eCleanup_BeginTurn;
    Template.AddTargetEffect(IncrementEffect);

    return Template;
}

static function EventListenerReturn ABBSmartOverwatchListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
    local XComGameStateContext_Ability AbilityContext;
    local XComGameState_Ability AbilityState, AttackingAbilityState;
    local XComGameState_Unit AttackingUnit;

    AbilityState = XComGameState_Ability(CallbackData);
    AttackingAbilityState = XComGameState_Ability(EventData);
    AbilityContext = XComGameStateContext_Ability(GameState.GetContext());

    if (AbilityState == none || AttackingAbilityState == none || AbilityContext == none
        || AbilityContext.InterruptionStatus == eInterruptionStatus_Interrupt
        || AbilityState.SourceWeapon.ObjectID == 0
        || AttackingAbilityState.SourceWeapon != AbilityState.SourceWeapon
        || AttackingAbilityState.GetMyTemplateName() != 'SniperStandardFire')
    {
        return ELR_NoInterrupt;
    }

    AttackingUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
    if (AttackingUnit != none && AbilityState.CanActivateAbilityForObserverEvent(AttackingUnit, AttackingUnit) == 'AA_Success')
    {
        AbilityState.AbilityTriggerAgainstSingleTarget(AttackingUnit.GetReference(), false, GameState.HistoryIndex);
    }

    return ELR_NoInterrupt;
}

static function X2AbilityTemplate AddABBCannonCloseCombatSpecialist()
{
    local X2AbilityTemplate Template;
    local X2AbilityTrigger_EventListener Trigger;
    local X2AbilityToHitCalc_StandardAim ToHitCalc;
    local X2AbilityCost_Ammo AmmoCost;
    local X2Condition_UnitProperty ShooterCondition;
    local X2Condition_UnitEffects SuppressedCondition;
    local X2Condition_UnitEffectsWithAbilitySource EffectsCondition;
    local X2Effect_Persistent MarkEffect;

    Template = class'X2Ability_WeaponCommon'.static.Add_StandardShot('ABBCannonCloseCombatSpecialist', false, false, false);
    Template.IconImage = "img:///UILibrary_LW_PerkPack.LW_AbilityCloseCombatSpecialist";
    Template.AlternateFriendlyNameFn = none;
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.bDontDisplayInAbilitySummary = false;
    Template.bDisplayInUITacticalText = true;
    Template.bDisplayInUITooltip = true;
    Template.bShowActivation = true;
    Template.bAllowFreeFireWeaponUpgrade = false;
    Template.BuildInterruptGameStateFn = none;
    Template.PostActivationEvents.Length = 0;

    Template.AbilityCosts.Length = 0;
    AmmoCost = new class'X2AbilityCost_Ammo';
    AmmoCost.iAmmo = 1;
    Template.AbilityCosts.AddItem(AmmoCost);

    ToHitCalc = new class'X2AbilityToHitCalc_StandardAim';
    ToHitCalc.bReactionFire = true;
    Template.AbilityToHitCalc = ToHitCalc;
    Template.AbilityToHitOwnerOnMissCalc = ToHitCalc;

    Template.AbilityTriggers.Length = 0;
    Trigger = new class'X2AbilityTrigger_EventListener';
    Trigger.ListenerData.EventID = 'ObjectMoved';
    Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
    Trigger.ListenerData.Filter = eFilter_None;
    Trigger.ListenerData.EventFn = ABBCannonCCSListener;
    Template.AbilityTriggers.AddItem(Trigger);

    ShooterCondition = new class'X2Condition_UnitProperty';
    ShooterCondition.ExcludeConcealed = true;
    Template.AbilityShooterConditions.AddItem(ShooterCondition);

    SuppressedCondition = new class'X2Condition_UnitEffects';
    SuppressedCondition.AddExcludeEffect(class'X2Effect_Suppression'.default.EffectName, 'AA_UnitIsSuppressed');
    SuppressedCondition.AddExcludeEffect('AreaSuppression', 'AA_UnitIsSuppressed');
    Template.AbilityShooterConditions.AddItem(SuppressedCondition);
    Template.AbilityTargetConditions.AddItem(default.LivingHostileUnitDisallowMindControlProperty);
    Template.AbilityTargetConditions.AddItem(class'X2Ability_DefaultAbilitySet'.static.OverwatchTargetEffectsCondition());

    EffectsCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
    EffectsCondition.AddExcludeEffect('ABBCannonCCS_MarkTarget', 'AA_DuplicateEffectIgnored');
    Template.AbilityTargetConditions.AddItem(EffectsCondition);

    MarkEffect = new class'X2Effect_Persistent';
    MarkEffect.EffectName = 'ABBCannonCCS_MarkTarget';
    MarkEffect.DuplicateResponse = eDupe_Allow;
    MarkEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnEnd);
    MarkEffect.SetupEffectOnShotContextResult(true, true);
    Template.AddTargetEffect(MarkEffect);

    return Template;
}

static function EventListenerReturn ABBCannonCCSListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
    local XComGameState_Ability AbilityState;
    local XComGameState_Unit CoveringUnit, TargetUnit;

    AbilityState = XComGameState_Ability(CallbackData);
    TargetUnit = XComGameState_Unit(EventData);
    if (AbilityState == none || TargetUnit == none)
    {
        return ELR_NoInterrupt;
    }

    CoveringUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
    if (CoveringUnit != none && CoveringUnit.IsEnemyUnit(TargetUnit) && CoveringUnit.TileDistanceBetween(TargetUnit) <= 5)
    {
        return AbilityState.TypicalOverwatchListener(EventData, EventSource, GameState, EventID, CallbackData);
    }

    return ELR_NoInterrupt;
}

static function X2AbilityTemplate AddFullReloadCannon_Crate()
{
    local X2AbilityTemplate Template;
    local X2AbilityCost_ActionPoints ActionPointCost;
    local X2Condition_UnitInventory InventoryCondition;

    Template = class'X2Ability_DefaultAbilitySet'.static.AddReloadAbility('FullReloadCannon_Crate');
    ActionPointCost = X2AbilityCost_ActionPoints(Template.AbilityCosts[0]);
    ActionPointCost.iNumPoints = 2;
    ActionPointCost.bConsumeAllPoints = true;

    InventoryCondition = new class'X2Condition_UnitInventory';
    InventoryCondition.RelevantSlot = eInvSlot_PrimaryWeapon;
    InventoryCondition.RequireWeaponCategory = 'cannon';
    Template.AbilityShooterConditions.AddItem(InventoryCondition);

    Template.IconImage = "img:///BetterIcons.Perks.CannonReload";
    Template.bDontDisplayInAbilitySummary = false;
    Template.bDisplayInUITooltip = true;
    Template.bDisplayInUITacticalText = true;
    Template.OverrideAbilityAvailabilityFn = none;

    return Template;
}

// Shotgun reloads. Same behavior as SingleReload and FullReload in ABBAReduxTJ, so this mod works without it.
static function X2AbilityTemplate AddSingleReload_Crate()
{
    local X2AbilityTemplate Template;

    // The stock reload already costs one action and does not end the turn.
    Template = class'X2Ability_DefaultAbilitySet'.static.AddReloadAbility('SingleReload_Crate');
    Template.IconImage = "img:///BetterIcons.Perks.SingleReload";
    Template.bDontDisplayInAbilitySummary = false;
    Template.bDisplayInUITooltip = true;
    Template.bDisplayInUITacticalText = true;
    Template.BuildNewGameStateFn = SingleReload_Crate_BuildGameState;

    return Template;
}

static function X2AbilityTemplate AddFullReload_Crate()
{
    local X2AbilityTemplate Template;
    local X2AbilityCost_ActionPoints ActionPointCost;
    local X2Condition_UnitInventory InventoryCondition;

    Template = class'X2Ability_DefaultAbilitySet'.static.AddReloadAbility('FullReload_Crate');
    ActionPointCost = X2AbilityCost_ActionPoints(Template.AbilityCosts[0]);
    ActionPointCost.iNumPoints = 2;
    ActionPointCost.bConsumeAllPoints = true;

    InventoryCondition = new class'X2Condition_UnitInventory';
    InventoryCondition.RelevantSlot = eInvSlot_PrimaryWeapon;
    InventoryCondition.RequireWeaponCategory = 'shotgun';
    Template.AbilityShooterConditions.AddItem(InventoryCondition);

    Template.IconImage = "img:///BetterIcons.Perks.FullReload";
    Template.bDontDisplayInAbilitySummary = false;
    Template.bDisplayInUITooltip = true;
    Template.bDisplayInUITacticalText = true;
    // Leave the reload hotkey and the empty-magazine HUD priority to Single Reload.
    Template.DefaultKeyBinding = -1;
    Template.OverrideAbilityAvailabilityFn = none;
    Template.BuildNewGameStateFn = FullReload_Crate_BuildGameState;

    return Template;
}

static function XComGameState SingleReload_Crate_BuildGameState(XComGameStateContext Context)
{
    return ShotgunReload_BuildGameState(Context, false);
}

static function XComGameState FullReload_Crate_BuildGameState(XComGameStateContext Context)
{
    return ShotgunReload_BuildGameState(Context, true);
}

// Unlike the stock reload, this always charges the action cost, even with a free reload upgrade.
static function XComGameState ShotgunReload_BuildGameState(XComGameStateContext Context, bool bFullReload)
{
    local XComGameState NewGameState;
    local XComGameState_Unit UnitState;
    local XComGameStateContext_Ability AbilityContext;
    local XComGameState_Ability AbilityState;
    local XComGameState_Item WeaponState;

    NewGameState = `XCOMHISTORY.CreateNewGameState(true, Context);
    AbilityContext = XComGameStateContext_Ability(Context);
    AbilityState = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(AbilityContext.InputContext.AbilityRef.ObjectID));

    WeaponState = XComGameState_Item(NewGameState.ModifyStateObject(class'XComGameState_Item', AbilityState.SourceWeapon.ObjectID));
    UnitState = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', AbilityContext.InputContext.SourceObject.ObjectID));

    AbilityState.GetMyTemplate().ApplyCost(AbilityContext, AbilityState, UnitState, WeaponState, NewGameState);

    if (bFullReload)
    {
        WeaponState.Ammo = WeaponState.GetClipSize();
    }
    else
    {
        WeaponState.Ammo += 1;
    }

    return NewGameState;
}

//Blobs
static function X2AbilityTemplate CreateABBAcidBlobCVAbility()
{
	local X2AbilityTemplate Template;	
	local X2AbilityCost_ActionPoints ActionPointCost;
	local X2Effect_ApplyWeaponDamage WeaponEffect;
	local X2AbilityTarget_Cursor CursorTarget;
	local X2AbilityMultiTarget_Radius RadiusMultiTarget;
	local X2Condition_UnitProperty UnitPropertyCondition;
	local X2AbilityTrigger_PlayerInput InputTrigger;
	local X2AbilityCharges Charges;
	local X2AbilityCost_Charges ChargeCost;
	local X2AbilityCooldown	Cooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBAcidBlobCV');
	Template.bDontDisplayInAbilitySummary = false;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_andromedon_acidblob"; // TODO: This needs to be changed

	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_AlwaysShow;
	Template.bUseAmmoAsChargesForHUD = false;

	Template.TargetingMethod = class'X2TargetingMethod_Grenade';

	// Charges on the ability
	Charges = new class 'X2AbilityCharges';
	Charges.InitialCharges = default.ABBAcidBlobCV_CHARGES;
	Template.AbilityCharges = Charges;
	
	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.ABBAcidBlobCV_Cooldown;
	Template.AbilityCooldown = Cooldown;
	
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);
	
	Template.AbilityToHitCalc = default.DeadEye;
	
	WeaponEffect = new class'X2Effect_ApplyWeaponDamage';
	WeaponEffect.DamageTypes.AddItem('Acid');
	Template.AddMultiTargetEffect(WeaponEffect);
	Template.AddMultiTargetEffect(new class'X2Effect_ApplyAcidToWorld');
	Template.AddMultiTargetEffect(class'X2StatusEffects'.static.CreateAcidBurningStatusEffect(2, 1));
	
	CursorTarget = new class'X2AbilityTarget_Cursor';
	CursorTarget.bRestrictToWeaponRange = true;
	Template.AbilityTargetStyle = CursorTarget;

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.bUseWeaponRadius = true;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	Template.AbilityShooterConditions.AddItem(UnitPropertyCondition);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	//Template.CustomFireAnim = 'FF_AcidBlob';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	//Template.CinescriptCameraType = "Andromedon_AcidBlob";

	// This action is considered 'hostile' and can be interrupted!
	Template.Hostility = eHostility_Offensive;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;
//BEGIN AUTOGENERATED CODE: Template Overrides 'AcidBlob'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'AcidBlob'

	return Template;
}

static function X2AbilityTemplate CreateABBAcidBlobMGAbility()
{
	local X2AbilityTemplate Template;	
	local X2AbilityCost_ActionPoints ActionPointCost;
	local X2Effect_ApplyWeaponDamage WeaponEffect;
	local X2AbilityTarget_Cursor CursorTarget;
	local X2AbilityMultiTarget_Radius RadiusMultiTarget;
	local X2Condition_UnitProperty UnitPropertyCondition;
	local X2AbilityTrigger_PlayerInput InputTrigger;
	local X2AbilityCharges Charges;
	local X2AbilityCost_Charges ChargeCost;
	local X2AbilityCooldown	Cooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBAcidBlobMG');
	Template.bDontDisplayInAbilitySummary = false;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_andromedon_acidblob"; // TODO: This needs to be changed

	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_AlwaysShow;
	Template.bUseAmmoAsChargesForHUD = false;

	Template.TargetingMethod = class'X2TargetingMethod_Grenade';

	// Charges on the ability
	Charges = new class 'X2AbilityCharges';
	Charges.InitialCharges = default.ABBAcidBlobMG_CHARGES;
	Template.AbilityCharges = Charges;
	
	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.ABBAcidBlobMG_Cooldown;
	Template.AbilityCooldown = Cooldown;
	
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);
	
	Template.AbilityToHitCalc = default.DeadEye;
	
	WeaponEffect = new class'X2Effect_ApplyWeaponDamage';
	WeaponEffect.DamageTypes.AddItem('Acid');
	Template.AddMultiTargetEffect(WeaponEffect);
	Template.AddMultiTargetEffect(new class'X2Effect_ApplyAcidToWorld');
	Template.AddMultiTargetEffect(class'X2StatusEffects'.static.CreateAcidBurningStatusEffect(2, 1));
	
	CursorTarget = new class'X2AbilityTarget_Cursor';
	CursorTarget.bRestrictToWeaponRange = true;
	Template.AbilityTargetStyle = CursorTarget;

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.bUseWeaponRadius = true;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	Template.AbilityShooterConditions.AddItem(UnitPropertyCondition);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	//Template.CustomFireAnim = 'FF_AcidBlob';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	//Template.CinescriptCameraType = "Andromedon_AcidBlob";

	// This action is considered 'hostile' and can be interrupted!
	Template.Hostility = eHostility_Offensive;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;
//BEGIN AUTOGENERATED CODE: Template Overrides 'AcidBlob'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'AcidBlob'

	return Template;
}

static function X2AbilityTemplate CreateABBAcidBlobBMAbility()
{
	local X2AbilityTemplate Template;	
	local X2AbilityCost_ActionPoints ActionPointCost;
	local X2Effect_ApplyWeaponDamage WeaponEffect;
	local X2AbilityTarget_Cursor CursorTarget;
	local X2AbilityMultiTarget_Radius RadiusMultiTarget;
	local X2Condition_UnitProperty UnitPropertyCondition;
	local X2AbilityTrigger_PlayerInput InputTrigger;
	local X2AbilityCharges Charges;
	local X2AbilityCost_Charges ChargeCost;
	local X2AbilityCooldown	Cooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBAcidBlobBM');
	Template.bDontDisplayInAbilitySummary = false;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_andromedon_acidblob"; // TODO: This needs to be changed

	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_AlwaysShow;
	Template.bUseAmmoAsChargesForHUD = false;

	Template.TargetingMethod = class'X2TargetingMethod_Grenade';

	// Charges on the ability
	Charges = new class 'X2AbilityCharges';
	Charges.InitialCharges = default.ABBAcidBlobBM_CHARGES;
	Template.AbilityCharges = Charges;
	
	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.ABBAcidBlobBM_Cooldown;
	Template.AbilityCooldown = Cooldown;
	
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);
	
	Template.AbilityToHitCalc = default.DeadEye;
	
	WeaponEffect = new class'X2Effect_ApplyWeaponDamage';
	WeaponEffect.DamageTypes.AddItem('Acid');
	Template.AddMultiTargetEffect(WeaponEffect);
	Template.AddMultiTargetEffect(new class'X2Effect_ApplyAcidToWorld');
	Template.AddMultiTargetEffect(class'X2StatusEffects'.static.CreateAcidBurningStatusEffect(2, 1));
	
	CursorTarget = new class'X2AbilityTarget_Cursor';
	CursorTarget.bRestrictToWeaponRange = true;
	Template.AbilityTargetStyle = CursorTarget;

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.bUseWeaponRadius = true;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	Template.AbilityShooterConditions.AddItem(UnitPropertyCondition);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	//Template.CustomFireAnim = 'FF_AcidBlob';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	//Template.CinescriptCameraType = "Andromedon_AcidBlob";

	// This action is considered 'hostile' and can be interrupted!
	Template.Hostility = eHostility_Offensive;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;
//BEGIN AUTOGENERATED CODE: Template Overrides 'AcidBlob'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'AcidBlob'

	return Template;
}

static function X2AbilityTemplate AddABBSureShotAbility()
{
	local X2AbilityTemplate							Template;
	local X2Effect_ABBSureShot					ActionEffect;
	
	`CREATE_X2ABILITY_TEMPLATE (Template, 'ABBSureShot');
	Template.IconImage = "img:///UILibrary_LW_PerkPack.LW_AbilityCloseEncounters";
	Template.AbilitySourceName = 'eAbilitySource_Perk';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_NeverShow;
	Template.Hostility = eHostility_Neutral;
	Template.DefaultSourceItemSlot = eInvSlot_SecondaryWeapon;
	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);
	//Template.bIsPassive = true;  // needs to be off to allow perks
	ActionEffect = new class 'X2Effect_ABBSureShot';
	ActionEffect.SetDisplayInfo (ePerkBuff_Passive, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage, true,,Template.AbilitySourceName);
	ActionEffect.BuildPersistentEffect(1, true, false);
	Template.AddTargetEffect(ActionEffect);
	Template.bCrossClassEligible = false;
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	// Visualization handled in Effect
	return Template;
}

static function X2AbilityTemplate ABBActivatePsiInducer()
{
	local X2AbilityTemplate					Template;
	local X2AbilityCharges					Charges;
	local X2AbilityCost_Charges             ChargeCost;
	local X2AbilityCooldown					Cooldown;
	local X2AbilityCost_ActionPoints        ActionPointCost;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'ABBActivatePsiInducer');

	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_ManualOverride";
	Template.AbilitySourceName = 'eAbilitySource_Perk';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Neutral;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = false;
	ActionPointCost.bFreeCost = default.bPsiInducerFreeAction;
	Template.AbilityCosts.AddItem(ActionPointCost);


	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = 1;
	Template.AbilityCooldown = Cooldown;

	Charges = new class 'X2AbilityCharges';
	Charges.InitialCharges = 3;
	Template.AbilityCharges = Charges;

	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 3;
	Template.AbilityCosts.AddItem(ChargeCost);
	
	Template.AbilityShooterConditions.AddItem(new class'X2Condition_ManualOverride');
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();	

	Template.AddTargetEffect(new class'X2Effect_HiddenReserves');

	Template.bSkipFireAction = true;
	Template.bShowActivation = true;
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.AbilityConfirmSound = "Manual_Override_Activate";
	// Add a secondary ability that will grant bonus charges on kills
	Template.AdditionalAbilities.AddItem('ABBPsiInducerTrigger');

	return Template;
}

static function X2AbilityTemplate ABBPsiInducerTrigger()
{
    local X2AbilityTemplate Template;
    local X2AbilityTrigger_EventListener EventListener;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'ABBPsiInducerTrigger');

    Template.AbilitySourceName = 'eAbilitySource_Perk';
    Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
    Template.Hostility = eHostility_Neutral;
    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

    EventListener = new class'X2AbilityTrigger_EventListener';
    EventListener.ListenerData.EventID = 'KillMail';
    EventListener.ListenerData.Filter = eFilter_Unit;
    EventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
    EventListener.ListenerData.Priority = 50;
    EventListener.ListenerData.EventFn = class'XComGameState_Ability'.static.AbilityTriggerEventListener_Self;
    Template.AbilityTriggers.AddItem(EventListener);
    Template.AddTargetEffect(new class'X2Effect_ABBPsiInducerCharge');

    Template.bSkipFireAction = true;
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    return Template;
}