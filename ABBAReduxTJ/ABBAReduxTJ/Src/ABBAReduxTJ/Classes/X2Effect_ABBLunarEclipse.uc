class X2Effect_ABBLunarEclipse extends X2Effect_Persistent config(ABBA_MiscWeapons_Options);

var config int BonusDamage;

function int GetAttackingDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState, const out EffectAppliedData AppliedData, const int CurrentDamage, optional XComGameState NewGameState)
{
    local XComGameState_Unit TargetUnit;

    if (AbilityState.SourceWeapon.ObjectID == 0
        || EffectState.ApplyEffectParameters.ItemStateObjectRef != AbilityState.SourceWeapon
        || AbilityState.IsMeleeAbility()
        || CurrentDamage <= 0
        || !class'XComGameStateContext_Ability'.static.IsHitResultHit(AppliedData.AbilityResultContext.HitResult))
    {
        return 0;
    }

    // The damage preview may not supply an effect reference.
    if (AppliedData.EffectRef.SourceTemplateName != ''
        && X2Effect_ApplyWeaponDamage(class'X2Effect'.static.GetX2Effect(AppliedData.EffectRef)) == none)
    {
        return 0;
    }

    TargetUnit = XComGameState_Unit(TargetDamageable);
    if (TargetUnit == none || TargetUnit.GetCurrentStat(eStat_HP) * 2 > TargetUnit.GetMaxStat(eStat_HP))
    {
        return 0;
    }

    return default.BonusDamage;
}

defaultproperties
{
    EffectName = "ABBLunarEclipse"
    DuplicateResponse = eDupe_Ignore
}