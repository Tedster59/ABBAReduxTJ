class X2Effect_ABBAntiMaterialCover extends X2Effect_Persistent config(ABBA_SniperRifle_Options);

// Damage penalty for low cover attacks IN FRACTIONS (i.e. 0.33 = 33% damage reduction)
var config float LowCoverDamageReduction;
// Damage penalty for high cover attacks IN FRACTIONS (i.e. 0.66 = 66% damage reduction)
var config float HighCoverDamageReduction;
// If `true`, the damage penalty will apply to all attacks
var config bool bSkipStandardAimCheck;
// If the previous flag is `false` and this is `true`, the damage penalty will apply to standard aim attacks that ignore cover
var config bool bSkipIgnoreCoverCheck;

function GetToHitModifiers(XComGameState_Effect EffectState, XComGameState_Unit Attacker, XComGameState_Unit Target, XComGameState_Ability AbilityState, class<X2AbilityToHitCalc> ToHitType, bool bMelee, bool bFlanking, bool bIndirectFire, out array<ShotModifierInfo> ShotModifiers)
{
    local X2AbilityTemplate                 AbilityTemplate;
    local X2AbilityToHitCalc_StandardAim    StandardAim;
    local GameRulesCache_VisibilityInfo     VisInfo;
    local ShotModifierInfo                  ShotInfo;

    AbilityTemplate = AbilityState.GetMyTemplate();
    StandardAim = X2AbilityToHitCalc_StandardAim(AbilityTemplate.AbilityToHitCalc);
    if (StandardAim != none)
    {
        // The source weapon has to match
        if (AbilityState.SourceWeapon.ObjectID == 0 || AbilityState.SourceWeapon != EffectState.ApplyEffectParameters.ItemStateObjectRef)
        {
            return;
        }

        // Don't apply to attacks that already ignore cover
        if (StandardAim.bIgnoreCoverBonus)
        {
            return;
        }

        // Using CanTakeCover() instead of bCanTakeCover because we want to know if the target can take cover *right now*
        if (Target.CanTakeCover() && `TACTICALRULES.VisibilityMgr.GetVisibilityInfo(Attacker.ObjectID, Target.ObjectID, VisInfo))
        {
            // High cover OR low cover with Low Profile
            if (VisInfo.TargetCover == CT_Standing || VisInfo.TargetCover == CT_Midlevel && Target.bTreatLowCoverasHigh)
            {
                ShotInfo.ModType = eHit_Success;
                ShotInfo.Reason = FriendlyName;
                ShotInfo.Value = class'X2AbilityToHitCalc_StandardAim'.default.HIGH_COVER_BONUS;
                ShotModifiers.AddItem(ShotInfo);
            }
            // Low cover and no Low Profile
            else if (VisInfo.TargetCover == CT_Midlevel)
            {
                ShotInfo.ModType = eHit_Success;
                ShotInfo.Reason = FriendlyName;
                ShotInfo.Value = class'X2AbilityToHitCalc_StandardAim'.default.LOW_COVER_BONUS;
                ShotModifiers.AddItem(ShotInfo);
            }
        }
    }
}

function float GetPostDefaultAttackingDamageModifier_CH(XComGameState_Effect EffectState, XComGameState_Unit SourceUnit, Damageable Target, XComGameState_Ability AbilityState, const out EffectAppliedData ApplyEffectParameters, float CurrentDamage, X2Effect_ApplyWeaponDamage WeaponDamageEffect, XComGameState NewGameState)
{
    local X2AbilityTemplate                 AbilityTemplate;
    local X2AbilityToHitCalc_StandardAim    StandardAim;
    local GameRulesCache_VisibilityInfo     VisInfo;
    local XComGameState_Unit                TargetUnit;
    local int                               DamageMod;

    // Sanity checks
    if (class'XComGameStateContext_Ability'.static.IsHitResultHit(ApplyEffectParameters.AbilityResultContext.HitResult))
    {
        if (CurrentDamage > 0)
        {
            // The source weapon has to match
            if (AbilityState.SourceWeapon.ObjectID == 0 || AbilityState.SourceWeapon != EffectState.ApplyEffectParameters.ItemStateObjectRef)
            {
                return 0;
            }

            if (!bSkipStandardAimCheck)
            {
                AbilityTemplate = AbilityState.GetMyTemplate();
                StandardAim = X2AbilityToHitCalc_StandardAim(AbilityTemplate.AbilityToHitCalc);
                if (StandardAim != none)
                {
                    if (!bSkipIgnoreCoverCheck && StandardAim.bIgnoreCoverBonus)
                    {
                        return 0;
                    }
                }
                else
                {
                    return 0;
                }
            }

            TargetUnit = XComGameState_Unit(Target);
            if (TargetUnit != none)
            {
                // Using CanTakeCover() instead of bCanTakeCover because we want to know if the target can take cover *right now*
                if (TargetUnit.CanTakeCover() && `TACTICALRULES.VisibilityMgr.GetVisibilityInfo(SourceUnit.ObjectID, TargetUnit.ObjectID, VisInfo))
                {
                    // High cover OR low cover with Low Profile
                    if (VisInfo.TargetCover == CT_Standing || VisInfo.TargetCover == CT_Midlevel && TargetUnit.bTreatLowCoverasHigh)
                    {
                        DamageMod = int(CurrentDamage * HighCoverDamageReduction);
                    }
                    // Low cover and no Low Profile
                    else if (VisInfo.TargetCover == CT_Midlevel)
                    {
                        DamageMod = int(CurrentDamage * LowCoverDamageReduction);
                    }
                    DamageMod = -1 * Clamp(DamageMod, 0, CurrentDamage);
                    return DamageMod;
                }
            }
        }
    }

    return 0;
}

defaultproperties
{
    EffectName = "ABBAntiMaterialCover"
    DuplicateResponse = eDupe_Ignore
    bRemoveWhenSourceDies = false
    bRemoveWhenTargetDies = false
}