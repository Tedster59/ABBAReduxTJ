class X2Effect_ABBSmartOverwatch extends X2Effect_ReserveOverwatchPoints;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject NewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
    local XComGameState_Unit TargetUnit;

    TargetUnit = XComGameState_Unit(NewTargetState);
    if (TargetUnit != none)
    {
        TargetUnit.ReserveActionPoints.AddItem(GetReserveType(ApplyEffectParameters, NewGameState));
    }
}