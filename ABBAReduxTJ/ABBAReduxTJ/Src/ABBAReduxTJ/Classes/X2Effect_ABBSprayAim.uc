class X2Effect_ABBSprayAim extends X2Effect_Persistent;

var int AimModifier;
var array<name> AbilitiesToAffect;
var array<name> AbilitiesRemovePenalty;

function GetToHitModifiers(XComGameState_Effect EffectState, XComGameState_Unit Attacker, XComGameState_Unit Target, XComGameState_Ability AbilityState, class<X2AbilityToHitCalc> ToHitType, bool bMelee, bool bFlanking, bool bIndirectFire, out array<ShotModifierInfo> ShotModifiers)
{
    local ShotModifierInfo ShotInfo;
    local name AbilityName;

    if (AbilitiesToAffect.Find(AbilityState.GetMyTemplateName()) != INDEX_NONE)
    {
        foreach AbilitiesRemovePenalty(AbilityName)
        {
            if (Attacker.HasSoldierAbility(AbilityName, true))
            {
                return;
            }
        }

        ShotInfo.ModType = eHit_Success;
        ShotInfo.Reason = FriendlyName;
        ShotInfo.Value = AimModifier;
        ShotModifiers.AddItem(ShotInfo);
    }
}

defaultproperties
{
    EffectName = ABBSprayAim
    DuplicateResponse = eDupe_Ignore
}