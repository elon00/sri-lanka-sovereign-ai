import LeanVerify.Transitions
namespace LeanVerify
def sri_lanka_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sri_lanka_sovereign_aiQuotaCap
end LeanVerify
