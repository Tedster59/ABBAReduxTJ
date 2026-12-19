class X2Effect_ChangeHitResultForAttacker extends X2Effect_Persistent;

var EAbilityHitResult ChangeHitResults[EAbilityHitResult.EnumCount]<BoundEnum=EAbilityHitResult>;

function bool ChangeHitResultForAttacker(XComGameState_Unit Attacker, XComGameState_Unit TargetUnit, XComGameState_Ability AbilityState, const EAbilityHitResult CurrentResult, out EAbilityHitResult NewHitResult)
{
    local XComGameStateHistory History;
    local XComGameState_Effect EffectState;
    local StateObjectReference EffectRef;
    local int idx;

    History = `XCOMHISTORY;
    foreach Attacker.AffectedByEffects(EffectRef, idx)
    {
        if (Attacker.AffectedByEffectNames[idx] == EffectName)
        {
            EffectState = XComGameState_Effect(History.GetGameStateForObjectID(EffectRef.ObjectID));
            if (AbilityState.SourceWeapon.ObjectID == EffectState.ApplyEffectParameters.ItemStateObjectRef.ObjectID)
            {
                NewHitResult = ChangeHitResults[CurrentResult];
                return true;
            }
        }
    }

    return false;
}

defaultproperties
{
    EffectName = ChangeHitResultForAttackerEffect
    DuplicateResponse = eDupe_Allow

    ChangeHitResults[eHit_Success] = eHit_Success
    ChangeHitResults[eHit_Crit] = eHit_Crit
    ChangeHitResults[eHit_Graze] = eHit_Graze
    ChangeHitResults[eHit_Miss] = eHit_Miss
    ChangeHitResults[eHit_LightningReflexes] = eHit_LightningReflexes
    ChangeHitResults[eHit_Untouchable] = eHit_Untouchable
    ChangeHitResults[eHit_CounterAttack] = eHit_CounterAttack
    ChangeHitResults[eHit_Parry] = eHit_Parry
    ChangeHitResults[eHit_Deflect] = eHit_Deflect
    ChangeHitResults[eHit_Reflect] = eHit_Reflect
}