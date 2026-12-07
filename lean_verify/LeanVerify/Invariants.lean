import LeanVerify.Transitions
namespace LeanVerify
def laos_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= laos_sovereign_aiQuotaCap
end LeanVerify
