package com.infinite.jsf.insurance.model;

public class MemberPlanRule {
	private String meberId;
	private Gender gender;
	private Relation relation;
	private InsurancePlan insurancePlan;
 
	public MemberPlanRule(String meberId, String name, int age, Gender gender, Relation relation,
			InsurancePlan insurancePlan) {
		super();
		this.meberId = meberId;
 
		this.gender = gender;
		this.relation = relation;
		this.insurancePlan = insurancePlan;
	}
 
	public String getMeberId() {
		return meberId;
	}
 
	public void setMeberId(String meberId) {
		this.meberId = meberId;
	}
 
	public Gender getGender() {
		return gender;
	}
 
	public void setGender(Gender gender) {
		this.gender = gender;
	}
 
	public Relation getRelation() {
		return relation;
	}
 
	public void setRelation(Relation relation) {
		this.relation = relation;
	}
 
	public InsurancePlan getInsurancePlan() {
		return insurancePlan;
	}
 
	public void setInsurancePlan(InsurancePlan insurancePlan) {
		this.insurancePlan = insurancePlan;
	}
 
	public MemberPlanRule() {
		super();
		// TODO Auto-generated constructor stub
	}
 
	@Override
	public String toString() {
		return "MemberPlanRule [meberId=" + meberId + ", gender=" + gender + ", relation=" + relation
				+ ", insurancePlan=" + insurancePlan + "]";
	}
 

}
