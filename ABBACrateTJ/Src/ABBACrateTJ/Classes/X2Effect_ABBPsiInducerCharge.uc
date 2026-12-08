class X2Effect_ABBPsiInducerCharge extends X2Effect;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
    local XComGameState_Unit UnitState;
    local XComGameState_Ability AbilityState;
    local StateObjectReference AbilityRef;
    local XComGameStateHistory History;

    UnitState = XComGameState_Unit(kNewTargetState);
    if (UnitState == none)
        return;

    History = `XCOMHISTORY;
    foreach UnitState.Abilities(AbilityRef)
    {
        AbilityState = XComGameState_Ability(NewGameState.GetGameStateForObjectID(AbilityRef.ObjectID));
        if (AbilityState == none)
            AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(AbilityRef.ObjectID));

        if (AbilityState == none || AbilityState.GetMyTemplateName() != 'ABBActivatePsiInducer')
            continue;

        AbilityState = XComGameState_Ability(NewGameState.ModifyStateObject(class'XComGameState_Ability', AbilityRef.ObjectID));
        AbilityState.iCharges += 1;
    }
}